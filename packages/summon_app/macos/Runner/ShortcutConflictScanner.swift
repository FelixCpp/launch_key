import AppKit
import ApplicationServices
import Carbon.HIToolbox

/// Eine Tastenkombination in vergleichbarer Form: Buchstabe (klein) + Carbon-Modifier.
struct KeyCombo: Hashable {
  let letter: String
  let modifiers: UInt32  // cmdKey | shiftKey | controlKey | optionKey
}

/// Ein Kürzel, das eine andere App oder macOS belegt.
struct ForeignShortcut {
  let combo: KeyCombo
  let sourceType: ConflictSourceType
  let sourceName: String
  let sourceBundleId: String?
  let action: String
}

/// Sucht Kürzel anderer Apps und von macOS, die mit Summon-Kürzeln kollidieren.
///
/// - Menüs laufender Apps über die Accessibility-API (braucht die Freigabe unter
///   Bedienungshilfen und läuft nicht in der App-Sandbox).
/// - Systemkürzel aus `com.apple.symbolichotkeys` plus einige feste Kürzel des Apple-Menüs.
///
/// Titel aus Menüs mit persönlichen Inhalten (Verlauf, Lesezeichen, zuletzt geöffnet …) werden
/// nicht übernommen – dort stehen Tab-Titel, Webseiten oder Dateinamen.
///
/// Nicht erkennbar: globale Hotkeys anderer Apps (Raycast, Alfred …), Kürzel, die nicht im
/// Menü stehen (z.B. viele Keybindings in VS Code), und Apps, die gerade nicht laufen.
enum ShortcutConflictScanner {
  /// Obergrenze pro AX-Anfrage. Hängt eine App, blockiert sie den Scan nicht lange.
  private static let messagingTimeout: Float = 0.5
  private static let maxMenuDepth = 6

  /// Menüs ändern sich selten, der erste AX-Zugriff kann aber dauern (Java-Apps wie
  /// Android Studio brauchen kalt mehrere Sekunden). Deshalb pro Prozess cachen.
  private static let cacheLifetime: TimeInterval = 5 * 60
  private static let cacheLock = NSLock()
  private static var cache: [pid_t: (date: Date, shortcuts: [ForeignShortcut])] = [:]

  static var isTrusted: Bool { AXIsProcessTrusted() }

  static func requestTrust() {
    let options = [kAXTrustedCheckOptionPrompt.takeUnretainedValue() as String: true] as CFDictionary
    if !AXIsProcessTrustedWithOptions(options),
      let url = URL(
        string: "x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility")
    {
      NSWorkspace.shared.open(url)
    }
  }

  static func scan(_ queries: [ConflictQueryDto]) async -> [ShortcutConflictDto] {
    let wanted = Dictionary(grouping: queries, by: \.combo)
    guard !wanted.isEmpty else { return [] }

    // Die Text-Input-Source-API (Tastaturlayout) ist nur auf dem Main Thread erlaubt –
    // abseits davon beendet macOS die App per `dispatch_assert_queue`.
    let lettersByKeyCode = await MainActor.run { currentLayoutLettersByKeyCode() }

    var foreign = systemShortcuts(lettersByKeyCode: lettersByKeyCode)
    if isTrusted {
      foreign += await menuShortcutsOfRunningApps()
    }

    var seen = Set<String>()
    var conflicts: [ShortcutConflictDto] = []
    for shortcut in foreign {
      for query in wanted[shortcut.combo] ?? [] {
        let key = "\(query.shortcutId)|\(shortcut.sourceName)|\(shortcut.action)"
        guard seen.insert(key).inserted else { continue }
        conflicts.append(
          ShortcutConflictDto(
            shortcutId: query.shortcutId,
            sourceType: shortcut.sourceType,
            sourceName: shortcut.sourceName,
            sourceBundleId: shortcut.sourceBundleId,
            action: shortcut.action))
      }
    }
    return conflicts
  }

  // MARK: - Menüs laufender Apps

  private struct AppInfo {
    let pid: pid_t
    let name: String
    let bundleId: String?
  }

  private static func menuShortcutsOfRunningApps() async -> [ForeignShortcut] {
    let ownPid = ProcessInfo.processInfo.processIdentifier
    let apps = NSWorkspace.shared.runningApplications
      .filter { $0.activationPolicy == .regular && $0.processIdentifier != ownPid }
      .map {
        AppInfo(
          pid: $0.processIdentifier, name: $0.localizedName ?? $0.bundleIdentifier ?? "?",
          bundleId: $0.bundleIdentifier)
      }

    // Jede App beantwortet AX-Anfragen in ihrem eigenen Prozess – parallel abfragen.
    return await withTaskGroup(of: [ForeignShortcut].self) { group in
      for app in apps {
        group.addTask { cachedMenuShortcuts(of: app) }
      }
      var all: [ForeignShortcut] = []
      for await shortcuts in group { all += shortcuts }
      return all
    }
  }

  private static func cachedMenuShortcuts(of app: AppInfo) -> [ForeignShortcut] {
    cacheLock.lock()
    // Beendete Prozesse aufräumen; PIDs werden von macOS wiederverwendet.
    cache = cache.filter { NSRunningApplication(processIdentifier: $0.key) != nil }
    let cached = cache[app.pid]
    cacheLock.unlock()

    if let cached, Date().timeIntervalSince(cached.date) < cacheLifetime {
      return cached.shortcuts
    }

    var timedOut = false
    let shortcuts = menuShortcuts(of: app, timedOut: &timedOut)

    // Unvollständige Ergebnisse nicht cachen – beim nächsten Scan neu versuchen.
    if !timedOut {
      cacheLock.lock()
      cache[app.pid] = (Date(), shortcuts)
      cacheLock.unlock()
    }
    return shortcuts
  }

  private static func menuShortcuts(of app: AppInfo, timedOut: inout Bool) -> [ForeignShortcut] {
    let element = AXUIElementCreateApplication(app.pid)
    AXUIElementSetMessagingTimeout(element, messagingTimeout)

    var menuBarRef: CFTypeRef?
    guard
      AXUIElementCopyAttributeValue(element, kAXMenuBarAttribute as CFString, &menuBarRef)
        == .success,
      let menuBarRef, CFGetTypeID(menuBarRef) == AXUIElementGetTypeID()
    else {
      // Kein Menü (noch nicht fertig gestartet oder Timeout): nicht cachen.
      timedOut = true
      return []
    }
    let menuBar = menuBarRef as! AXUIElement

    // Das erste Menü ist das Apple-Menü – das ist in jeder App gleich und wird
    // unter den Systemkürzeln geführt.
    let topLevel = Array(children(of: menuBar).dropFirst())

    var result: [ForeignShortcut] = []
    for item in topLevel {
      walk(item, path: [], depth: 0, app: app, into: &result, timedOut: &timedOut)
    }
    return result
  }

  private static let attributeNames =
    [
      kAXRoleAttribute, kAXTitleAttribute, kAXMenuItemCmdCharAttribute,
      kAXMenuItemCmdModifiersAttribute, kAXChildrenAttribute,
    ] as CFArray

  private static func walk(
    _ element: AXUIElement, path: [String], depth: Int, app: AppInfo,
    into result: inout [ForeignShortcut], timedOut: inout Bool
  ) {
    guard depth <= maxMenuDepth else { return }

    // Alle Attribute in einer IPC-Anfrage statt fünf einzelnen.
    var valuesRef: CFArray?
    let error = AXUIElementCopyMultipleAttributeValues(
      element, attributeNames, AXCopyMultipleAttributeOptions(rawValue: 0), &valuesRef)
    if error == .cannotComplete { timedOut = true }
    guard error == .success, let values = valuesRef as? [Any], values.count == 5 else { return }

    let role = values[0] as? String
    let title = (values[1] as? String).flatMap { $0.isEmpty ? nil : $0 }
    let cmdChar = values[2] as? String
    let axModifiers = (values[3] as? NSNumber)?.intValue ?? 0
    let children = (values[4] as? [AnyObject] ?? []).map { $0 as! AXUIElement }

    // AXMenu-Elemente haben keinen sinnvollen Titel; Menüleisten-Einträge und Menüpunkte schon.
    var currentPath = path
    if role != kAXMenuRole, let title { currentPath.append(title) }

    if role == kAXMenuItemRole, let cmdChar, let letter = normalizedLetter(cmdChar) {
      result.append(
        ForeignShortcut(
          combo: KeyCombo(letter: letter, modifiers: carbonModifiers(fromAX: axModifiers)),
          sourceType: .application,
          sourceName: app.name,
          sourceBundleId: app.bundleId,
          action: displayPath(currentPath)))
    }

    for child in children {
      walk(
        child, path: currentPath, depth: depth + 1, app: app, into: &result, timedOut: &timedOut)
    }
  }

  // MARK: - Persönliche Inhalte

  /// Menütitel, unter denen Einträge mit persönlichen Inhalten stehen. Verglichen wird klein
  /// geschrieben und als Teilstring, damit z.B. "Open Recent" und "Kürzlich geschlossene Tabs"
  /// greifen. Deutsch und Englisch – weitere Sprachen bei Bedarf ergänzen.
  private static let personalMenuMarkers = [
    "history", "verlauf", "chronik",
    "bookmark", "lesezeichen", "favorit",
    "recent", "zuletzt", "kürzlich",
  ]

  /// Der Pfad zum Menüpunkt, wie er angezeigt wird. Liegt der Punkt in einem Menü mit
  /// persönlichen Inhalten, wird sein eigener Titel (und alles unterhalb des Menüs) durch
  /// "…" ersetzt – der Konflikt bleibt sichtbar, der Inhalt nicht.
  static func displayPath(_ path: [String]) -> String {
    let containers = path.dropLast()
    if let index = containers.firstIndex(where: isPersonalMenu) {
      return (path[...index] + ["…"]).joined(separator: " › ")
    }
    return path.joined(separator: " › ")
  }

  private static func isPersonalMenu(_ title: String) -> Bool {
    let lowered = title.lowercased()
    return personalMenuMarkers.contains { lowered.contains($0) }
  }

  private static func children(of element: AXUIElement) -> [AXUIElement] {
    var ref: CFTypeRef?
    guard AXUIElementCopyAttributeValue(element, kAXChildrenAttribute as CFString, &ref) == .success
    else { return [] }
    return (ref as? [AnyObject] ?? []).map { $0 as! AXUIElement }
  }

  /// `kAXMenuItemModifier*`: Bits für Shift, Option, Control – und "kein Command",
  /// denn ⌘ ist bei Menüs der Normalfall.
  /// Werte wie in `AXAttributeConstants.h`, dort als C-Enum ohne Swift-Import.
  private static let axModifierShift = 1 << 0
  private static let axModifierOption = 1 << 1
  private static let axModifierControl = 1 << 2
  private static let axModifierNoCommand = 1 << 3

  private static func carbonModifiers(fromAX ax: Int) -> UInt32 {
    var modifiers: UInt32 = 0
    if ax & axModifierNoCommand == 0 { modifiers |= UInt32(cmdKey) }
    if ax & axModifierShift != 0 { modifiers |= UInt32(shiftKey) }
    if ax & axModifierOption != 0 { modifiers |= UInt32(optionKey) }
    if ax & axModifierControl != 0 { modifiers |= UInt32(controlKey) }
    return modifiers
  }

  /// Nur einzelne Buchstaben/Ziffern sind mit Summon-Kürzeln vergleichbar.
  private static func normalizedLetter(_ raw: String) -> String? {
    let trimmed = raw.trimmingCharacters(in: .whitespaces)
    guard trimmed.count == 1, let scalar = trimmed.unicodeScalars.first,
      CharacterSet.alphanumerics.contains(scalar)
    else { return nil }
    return trimmed.lowercased()
  }

  // MARK: - Systemkürzel

  private static let shiftFlag = 1 << 17
  private static let controlFlag = 1 << 18
  private static let optionFlag = 1 << 19
  private static let commandFlag = 1 << 20

  /// Bekannte Einträge aus `com.apple.symbolichotkeys`. Unbekannte IDs werden mit Nummer angezeigt.
  private static let symbolicHotKeyNames: [Int: String] = [
    27: "Fokus auf nächstes Fenster",
    28: "Bildschirmfoto als Datei sichern",
    29: "Bildschirmfoto in die Zwischenablage",
    30: "Auswahl als Datei sichern",
    31: "Auswahl in die Zwischenablage",
    32: "Mission Control",
    33: "Programmfenster",
    36: "Schreibtisch anzeigen",
    52: "Dock ein-/ausblenden",
    60: "Vorherige Eingabequelle",
    61: "Nächste Eingabequelle",
    64: "Spotlight-Suche",
    65: "Finder-Suchfenster",
    79: "Einen Space nach links",
    81: "Einen Space nach rechts",
    98: "Hilfe-Menü anzeigen",
    184: "Bildschirmfoto-Optionen",
  ]

  /// Standardkürzel, die auch dann aktiv sind, wenn sie (noch) nicht in der Plist stehen.
  /// ID `nil`: lässt sich nicht abschalten (Apple-Menü).
  private static let defaultSystemShortcuts: [(id: Int?, combo: KeyCombo, action: String)] = [
    (52, KeyCombo(letter: "d", modifiers: UInt32(cmdKey | optionKey)), "Dock ein-/ausblenden"),
    (nil, KeyCombo(letter: "q", modifiers: UInt32(cmdKey | controlKey)), "Bildschirm sperren"),
    (nil, KeyCombo(letter: "q", modifiers: UInt32(cmdKey | shiftKey)), "Abmelden"),
  ]

  private static func systemShortcuts(lettersByKeyCode: [Int: String]) -> [ForeignShortcut] {
    let raw =
      CFPreferencesCopyAppValue(
        "AppleSymbolicHotKeys" as CFString, "com.apple.symbolichotkeys" as CFString)
      as? [String: Any] ?? [:]

    var result: [ForeignShortcut] = []
    var configuredIds = Set<Int>()

    for (key, value) in raw {
      guard let id = Int(key), let entry = value as? [String: Any] else { continue }
      configuredIds.insert(id)

      guard (entry["enabled"] as? NSNumber)?.boolValue == true,
        let valueDict = entry["value"] as? [String: Any],
        let parameters = valueDict["parameters"] as? [NSNumber], parameters.count == 3
      else { continue }

      let ascii = parameters[0].intValue
      let keyCode = parameters[1].intValue
      let flags = parameters[2].intValue

      // Die Plist speichert den physischen Keycode – über das aktuelle Layout in den
      // Buchstaben übersetzen, damit der Vergleich zu Summon (zeichenbasiert) passt.
      let letter =
        lettersByKeyCode[keyCode]
        ?? (ascii < 128 ? Character(UnicodeScalar(UInt8(ascii))).lowercased() : nil)
      guard let letter, let normalized = normalizedLetter(letter) else { continue }

      var modifiers: UInt32 = 0
      if flags & commandFlag != 0 { modifiers |= UInt32(cmdKey) }
      if flags & shiftFlag != 0 { modifiers |= UInt32(shiftKey) }
      if flags & optionFlag != 0 { modifiers |= UInt32(optionKey) }
      if flags & controlFlag != 0 { modifiers |= UInt32(controlKey) }

      result.append(
        ForeignShortcut(
          combo: KeyCombo(letter: normalized, modifiers: modifiers),
          sourceType: .system,
          sourceName: "macOS",
          sourceBundleId: nil,
          action: symbolicHotKeyNames[id] ?? "Systemkürzel #\(id)"))
    }

    for fallback in defaultSystemShortcuts {
      if let id = fallback.id, configuredIds.contains(id) { continue }
      result.append(
        ForeignShortcut(
          combo: fallback.combo, sourceType: .system, sourceName: "macOS",
          sourceBundleId: nil, action: fallback.action))
    }
    return result
  }

  /// Umkehrung von `KeyCodeResolver`: Keycode -> Buchstabe im aktuellen Layout.
  @MainActor
  private static func currentLayoutLettersByKeyCode() -> [Int: String] {
    var map: [Int: String] = [:]
    for scalar in UnicodeScalar("a").value...UnicodeScalar("z").value {
      let letter = String(UnicodeScalar(scalar)!)
      if let code = KeyCodeResolver.keyCode(for: letter) { map[Int(code)] = letter }
    }
    for digit in 0...9 {
      if let code = KeyCodeResolver.keyCode(for: "\(digit)") { map[Int(code)] = "\(digit)" }
    }
    return map
  }
}

extension ConflictQueryDto {
  fileprivate var combo: KeyCombo {
    var modifiers: UInt32 = 0
    if isCmd { modifiers |= UInt32(cmdKey) }
    if isShift { modifiers |= UInt32(shiftKey) }
    if isCtrl { modifiers |= UInt32(controlKey) }
    if isOption { modifiers |= UInt32(optionKey) }
    return KeyCombo(letter: letter.lowercased(), modifiers: modifiers)
  }
}
