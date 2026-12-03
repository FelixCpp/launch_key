import Carbon.HIToolbox
import Cocoa

/// Fängt registrierte Kombinationen per `CGEventTap` ab, bevor andere Apps sie sehen – auch
/// solche mit eigenen globalen Carbon-Hotkeys (Raycast, Alfred …), selbst exklusiv registrierte.
///
/// Ergänzt die Carbon-Hotkeys im `HotKeyCenter`, ersetzt sie aber nicht:
/// - Ohne Freigabe unter Bedienungshilfen gibt es keinen Tap.
/// - Bei Secure Input (Passwortfelder, 1Password …) sieht der Tap keine Tastendrücke.
/// In beiden Fällen greift weiterhin der Carbon-Hotkey. Schluckt der Tap eine Kombination,
/// erreicht sie auch den eigenen Carbon-Hotkey nicht mehr – es wird also nicht doppelt ausgelöst.
///
/// Läuft auf dem Main-Thread. Der Callback muss schnell sein: Braucht er zu lange, schaltet
/// macOS den Tap ab (`tapDisabledByTimeout`).
final class HotKeyEventTap {
  struct Combo: Hashable {
    let keyCode: UInt32
    let modifiers: UInt32  // Carbon-Modifier, wie in `HotKeySpec`
  }

  /// Welche Kombination welchen Shortcut auslöst. Was nicht drinsteht, wird durchgereicht.
  var lookup: [Combo: UInt32] = [:]

  /// Wird mit der Shortcut-ID aufgerufen, sobald der Tap eine Kombination geschluckt hat.
  var onMatch: ((UInt32) -> Void)?

  /// macOS meldet die Änderung, bevor `AXIsProcessTrusted()` den neuen Wert liefert.
  private static let trustSettleDelay: TimeInterval = 0.5

  private var port: CFMachPort?
  private var runLoopSource: CFRunLoopSource?
  private var observers: [(center: NotificationCenter, token: NSObjectProtocol)] = []

  /// Keycodes, deren keyDown geschluckt wurde. Das passende keyUp wird ebenfalls geschluckt,
  /// sonst bekäme die aktive App ein verwaistes keyUp.
  private var swallowedKeyCodes = Set<Int64>()

  var isActive: Bool {
    guard let port else { return false }
    return CGEvent.tapIsEnabled(tap: port)
  }

  /// Installiert den Tap und prüft bei passenden Ereignissen erneut, ob er (noch) läuft. So
  /// greift er, sobald der Nutzer Summon unter Bedienungshilfen freigibt – ohne Neustart.
  func start() {
    guard observers.isEmpty else { return }

    // Summon wird aktiv, wenn das Panel aufgeht – typischerweise der nächste Schritt,
    // nachdem der Nutzer in den Systemeinstellungen die Freigabe erteilt hat.
    let appToken = NotificationCenter.default.addObserver(
      forName: NSApplication.didBecomeActiveNotification, object: nil, queue: .main
    ) { [weak self] _ in
      self?.refresh()
    }

    // Undokumentiert, aber verbreitet: macOS verschickt diese Benachrichtigung, sobald sich
    // die Liste unter Bedienungshilfen ändert. Damit greift der Tap sofort.
    let distributed = DistributedNotificationCenter.default()
    let trustToken = distributed.addObserver(
      forName: NSNotification.Name("com.apple.accessibility.api"), object: nil, queue: .main
    ) { [weak self] _ in
      DispatchQueue.main.asyncAfter(deadline: .now() + Self.trustSettleDelay) {
        self?.refresh()
      }
    }

    observers = [(NotificationCenter.default, appToken), (distributed, trustToken)]
    refresh()
  }

  /// Bringt den Tap in den Zustand, der zur aktuellen Freigabe passt.
  private func refresh() {
    if isActive { return }

    // Ein Tap, dessen Freigabe entzogen wurde, wird von macOS deaktiviert und lässt sich
    // danach nicht zuverlässig wiederbeleben – also wegwerfen und neu anlegen.
    uninstall()
    _ = install()
  }

  private func uninstall() {
    guard let port else { return }
    CGEvent.tapEnable(tap: port, enable: false)
    if let runLoopSource {
      CFRunLoopRemoveSource(CFRunLoopGetMain(), runLoopSource, .commonModes)
    }
    CFMachPortInvalidate(port)
    self.port = nil
    runLoopSource = nil
    swallowedKeyCodes.removeAll()
    NSLog("Summon: Event Tap entfernt")
  }

  private func install() -> Bool {
    guard AXIsProcessTrusted() else { return false }

    let mask = CGEventMask(
      (1 << CGEventType.keyDown.rawValue) | (1 << CGEventType.keyUp.rawValue))

    guard
      let port = CGEvent.tapCreate(
        tap: .cgSessionEventTap,
        place: .headInsertEventTap,
        options: .defaultTap,
        eventsOfInterest: mask,
        callback: { _, type, event, userInfo in
          let tap = Unmanaged<HotKeyEventTap>.fromOpaque(userInfo!).takeUnretainedValue()
          return tap.handle(type: type, event: event)
        },
        // Der Tap gehört zum HotKeyCenter-Singleton und lebt so lange wie die App.
        userInfo: Unmanaged.passUnretained(self).toOpaque())
    else { return false }

    let source = CFMachPortCreateRunLoopSource(nil, port, 0)
    CFRunLoopAddSource(CFRunLoopGetMain(), source, .commonModes)
    CGEvent.tapEnable(tap: port, enable: true)
    self.port = port
    runLoopSource = source
    NSLog("Summon: Event Tap aktiv")
    return true
  }

  // MARK: - Callback

  private func handle(type: CGEventType, event: CGEvent) -> Unmanaged<CGEvent>? {
    switch type {
    case .tapDisabledByTimeout, .tapDisabledByUserInput:
      if let port { CGEvent.tapEnable(tap: port, enable: true) }
      return Unmanaged.passUnretained(event)

    case .keyDown:
      let keyCode = event.getIntegerValueField(.keyboardEventKeycode)
      let combo = Combo(keyCode: UInt32(keyCode), modifiers: Self.carbonModifiers(of: event.flags))
      guard let id = lookup[combo] else { return Unmanaged.passUnretained(event) }

      swallowedKeyCodes.insert(keyCode)
      // Gehaltene Taste: weiter schlucken, aber nur einmal auslösen (wie Carbon-Hotkeys).
      if event.getIntegerValueField(.keyboardEventAutorepeat) == 0 {
        // Nicht im Callback selbst starten – der muss sofort zurückkehren.
        DispatchQueue.main.async { [weak self] in self?.onMatch?(id) }
      }
      return nil

    case .keyUp:
      let keyCode = event.getIntegerValueField(.keyboardEventKeycode)
      if swallowedKeyCodes.remove(keyCode) != nil { return nil }
      return Unmanaged.passUnretained(event)

    default:
      return Unmanaged.passUnretained(event)
    }
  }

  /// Nur die vier Sondertasten zählen – Caps Lock, Fn usw. werden ignoriert (wie bei Carbon).
  private static func carbonModifiers(of flags: CGEventFlags) -> UInt32 {
    var modifiers: UInt32 = 0
    if flags.contains(.maskCommand) { modifiers |= UInt32(cmdKey) }
    if flags.contains(.maskShift) { modifiers |= UInt32(shiftKey) }
    if flags.contains(.maskControl) { modifiers |= UInt32(controlKey) }
    if flags.contains(.maskAlternate) { modifiers |= UInt32(optionKey) }
    return modifiers
  }
}
