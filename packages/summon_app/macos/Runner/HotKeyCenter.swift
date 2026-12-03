import Carbon.HIToolbox
import Cocoa

/// Ein gewünschter Shortcut, so wie er aus Dart kommt.
struct HotKeySpec: Equatable {
  let letter: String
  let modifiers: UInt32  // Carbon-Modifier: cmdKey | shiftKey | controlKey | optionKey
  let applicationPath: String
}

enum HotKeyError: Equatable {
  /// Für den Buchstaben gibt es im aktuellen Tastaturlayout keine Taste.
  case unknownKey
  /// Die Kombination ist bereits belegt (andere App oder doppelt in Summon).
  case alreadyTaken
  case osStatus(OSStatus)
}

/// Registriert systemweite Hotkeys und startet beim Auslösen die hinterlegte App.
///
/// Zwei Wege, die sich ergänzen:
/// - `HotKeyEventTap`: hat Vorrang vor anderen Apps, braucht aber die Freigabe unter
///   Bedienungshilfen und ist bei Secure Input blind.
/// - Carbon `RegisterEventHotKey`: funktioniert immer, löst bei gleicher Kombination aber
///   zusätzlich zu anderen Apps aus (oder gar nicht, wenn eine andere App sie exklusiv hält).
/// Alle Methoden müssen auf dem Main-Thread aufgerufen werden.
final class HotKeyCenter {
  static let shared = HotKeyCenter()

  /// Wird nach jedem ausgelösten Hotkey aufgerufen (z.B. um Dart zu informieren).
  var onHotKeyPressed: ((Int) -> Void)?

  /// Stumm: Die Hotkeys bleiben registriert (niemand sonst bekommt die Kombination), ein
  /// Tastendruck wird aber still geschluckt, statt die App zu starten.
  var isMuted = false

  private struct Registration {
    let spec: HotKeySpec
    let keyCode: UInt32
    let ref: EventHotKeyRef
  }

  private static let signature: OSType = 0x534D_4E4E  // 'SMNN'

  /// Die von Dart gewünschten Hotkeys – bleiben auch während einer Pause erhalten.
  private var desired: [UInt32: HotKeySpec] = [:]
  private var registered: [UInt32: Registration] = [:]
  /// Pausiert: Alle Hotkeys sind bei macOS abgemeldet (z.B. während ein Shortcut
  /// aufgenommen wird, damit die Tastendrücke das Panel erreichen).
  private var isSuspended = false
  private var handlerRef: EventHandlerRef?

  private let eventTap = HotKeyEventTap()

  /// Schutz gegen doppeltes Auslösen, falls Tap und Carbon-Hotkey denselben Tastendruck sehen.
  private static let duplicateWindow: TimeInterval = 0.3
  private var lastTrigger: (id: UInt32, date: Date)?

  private init() {
    eventTap.onMatch = { [weak self] id in self?.handleHotKey(id: id) }
    eventTap.start()

    // Wechselt der Nutzer das Tastaturlayout (z.B. DE <-> US), liegen Buchstaben auf anderen
    // Tasten. Dann alles mit den neuen Keycodes neu abgleichen.
    DistributedNotificationCenter.default().addObserver(
      forName: NSNotification.Name(kTISNotifySelectedKeyboardInputSourceChanged as String),
      object: nil, queue: .main
    ) { [weak self] _ in
      _ = self?.apply()
    }
  }

  // MARK: - Sync

  /// Setzt die gewünschten Hotkeys und gleicht sie mit den registrierten ab.
  /// Während einer Pause werden sie nur gemerkt.
  /// - Returns: Fehler pro Shortcut-ID; leer, wenn alles geklappt hat.
  func sync(_ specs: [UInt32: HotKeySpec]) -> [UInt32: HotKeyError] {
    desired = specs
    return apply()
  }

  /// Pausiert die Hotkeys (alle abmelden) bzw. setzt sie fort (gewünschte neu registrieren).
  /// - Returns: Fehler pro Shortcut-ID; leer, wenn alles geklappt hat.
  func setSuspended(_ suspended: Bool) -> [UInt32: HotKeyError] {
    isSuspended = suspended
    return apply()
  }

  /// Gleicht die registrierten Hotkeys mit dem Sollzustand ab. Unveränderte bleiben
  /// registriert, entfernte/geänderte werden abgemeldet, neue registriert.
  private func apply() -> [UInt32: HotKeyError] {
    installHandlerIfNeeded()
    let specs = isSuspended ? [:] : desired

    let resolvedKeyCodes = specs.mapValues { KeyCodeResolver.keyCode(for: $0.letter) }

    // 1. Abmelden, was weg ist oder sich geändert hat (inkl. geändertem Keycode durch Layoutwechsel).
    for (id, registration) in registered {
      let stillValid =
        specs[id] == registration.spec
        && resolvedKeyCodes[id] == registration.keyCode
      if !stillValid {
        UnregisterEventHotKey(registration.ref)
        registered[id] = nil
      }
    }

    // 2. Registrieren, was neu ist. Sortiert, damit bei Duplikaten deterministisch
    //    der Shortcut mit der kleineren ID gewinnt.
    var errors: [UInt32: HotKeyError] = [:]
    for id in specs.keys.sorted() where registered[id] == nil {
      let spec = specs[id]!
      guard let keyCode = resolvedKeyCodes[id] ?? nil else {
        errors[id] = .unknownKey
        continue
      }

      var ref: EventHotKeyRef?
      let status = RegisterEventHotKey(
        keyCode, spec.modifiers,
        EventHotKeyID(signature: Self.signature, id: id),
        GetApplicationEventTarget(), 0, &ref)

      if status == noErr, let ref {
        registered[id] = Registration(spec: spec, keyCode: keyCode, ref: ref)
      } else if status == eventHotKeyExistsErr {
        errors[id] = .alreadyTaken
      } else {
        errors[id] = .osStatus(status)
      }
    }

    // Der Tap fängt dieselben Kombinationen ab wie die Carbon-Hotkeys. Bei Duplikaten gewinnt –
    // wie oben – der Shortcut mit der kleineren ID.
    eventTap.lookup = Dictionary(
      registered.map { id, registration in
        (
          HotKeyEventTap.Combo(keyCode: registration.keyCode, modifiers: registration.spec.modifiers),
          id
        )
      },
      uniquingKeysWith: min)

    return errors
  }

  // MARK: - Event handling

  private func installHandlerIfNeeded() {
    guard handlerRef == nil else { return }
    var spec = EventTypeSpec(
      eventClass: OSType(kEventClassKeyboard),
      eventKind: UInt32(kEventHotKeyPressed))

    InstallEventHandler(
      GetApplicationEventTarget(),
      { _, event, _ in
        var hotKeyID = EventHotKeyID()
        let status = GetEventParameter(
          event, EventParamName(kEventParamDirectObject), EventParamType(typeEventHotKeyID),
          nil, MemoryLayout<EventHotKeyID>.size, nil, &hotKeyID)
        guard status == noErr, hotKeyID.signature == HotKeyCenter.signature else {
          return OSStatus(eventNotHandledErr)
        }
        HotKeyCenter.shared.handleHotKey(id: hotKeyID.id)
        return noErr
      },
      1, &spec, nil, &handlerRef)
  }

  private func handleHotKey(id: UInt32) {
    // Stumm: Das Event gilt trotzdem als behandelt und wird damit geschluckt.
    guard !isMuted, let spec = registered[id]?.spec else { return }

    let now = Date()
    if let lastTrigger, lastTrigger.id == id,
      now.timeIntervalSince(lastTrigger.date) < Self.duplicateWindow
    {
      return
    }
    lastTrigger = (id, now)

    launchApplication(atPath: spec.applicationPath)
    onHotKeyPressed?(Int(id))
  }

  private func launchApplication(atPath path: String) {
    let url = URL(fileURLWithPath: path)
    let configuration = NSWorkspace.OpenConfiguration()
    configuration.activates = true
    NSWorkspace.shared.openApplication(at: url, configuration: configuration) { _, error in
      if let error {
        NSLog("Summon: Konnte \(path) nicht starten: \(error.localizedDescription)")
      }
    }
  }
}

// MARK: - Buchstabe -> Keycode

/// Carbon-Hotkeys arbeiten mit *physischen* Keycodes (`kVK_ANSI_Z` ist die Taste, auf der bei
/// US-Layout „Z“ steht — auf QWERTZ also „Y“). Damit „⌘Z“ auf jedem Layout die Taste mit dem
/// „Z“-Aufdruck meint, wird der Keycode über das aktuelle Tastaturlayout gesucht.
enum KeyCodeResolver {
  static func keyCode(for letter: String) -> UInt32? {
    let target = letter.lowercased()
    guard !target.isEmpty,
      let source = TISCopyCurrentASCIICapableKeyboardLayoutInputSource()?.takeRetainedValue(),
      let rawLayoutData = TISGetInputSourceProperty(source, kTISPropertyUnicodeKeyLayoutData)
    else { return nil }

    let layoutData = Unmanaged<CFData>.fromOpaque(rawLayoutData).takeUnretainedValue() as Data
    return layoutData.withUnsafeBytes { buffer -> UInt32? in
      guard let layout = buffer.baseAddress?.assumingMemoryBound(to: UCKeyboardLayout.self)
      else { return nil }

      for keyCode in UInt16(0)..<128 {
        var deadKeyState: UInt32 = 0
        var chars = [UniChar](repeating: 0, count: 4)
        var length = 0
        let status = UCKeyTranslate(
          layout, keyCode, UInt16(kUCKeyActionDown), 0, UInt32(LMGetKbdType()),
          OptionBits(kUCKeyTranslateNoDeadKeysBit), &deadKeyState, chars.count, &length, &chars)
        if status == noErr, length > 0,
          String(utf16CodeUnits: chars, count: length).lowercased() == target
        {
          return UInt32(keyCode)
        }
      }
      return nil
    }
  }
}
