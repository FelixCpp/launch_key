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
/// Ein aktiver Tap hält jeden Tastendruck im System an, bis sein Callback zurückkehrt. Deshalb
/// läuft er auf einem eigenen Thread: Ist der Main-Thread (den sich Summon mit Flutter teilt)
/// beschäftigt, stockt sonst das Tippen in allen Apps.
///
/// Die öffentliche Schnittstelle ist für den Main-Thread gedacht.
final class HotKeyEventTap {
  struct Combo: Hashable {
    let keyCode: UInt32
    let modifiers: UInt32  // Carbon-Modifier, wie in `HotKeySpec`
  }

  /// Welche Kombination welchen Shortcut auslöst. Was nicht drinsteht, wird durchgereicht.
  var lookup: [Combo: UInt32] {
    get { state.withLock { $0.lookup } }
    set { state.withLock { $0.lookup = newValue } }
  }

  /// Wird auf dem Main-Thread mit der Shortcut-ID aufgerufen, sobald der Tap eine
  /// Kombination geschluckt hat.
  var onMatch: ((UInt32) -> Void)?

  /// macOS meldet die Änderung, bevor `AXIsProcessTrusted()` den neuen Wert liefert.
  private static let trustSettleDelay: TimeInterval = 0.5

  /// Von Main- und Tap-Thread geteilt.
  fileprivate struct SharedState {
    var lookup: [Combo: UInt32] = [:]

    /// Keycodes, deren keyDown geschluckt wurde. Das passende keyUp wird ebenfalls
    /// geschluckt, sonst bekäme die aktive App ein verwaistes keyUp.
    var swallowedKeyCodes = Set<Int64>()
  }

  fileprivate let state = Locked(SharedState())

  private var thread: TapThread?
  private var observers: [(center: NotificationCenter, token: NSObjectProtocol)] = []

  var isActive: Bool {
    guard let thread else { return false }
    return CGEvent.tapIsEnabled(tap: thread.port)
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
    install()
  }

  private func uninstall() {
    guard let thread else { return }
    thread.stop()
    self.thread = nil
    state.withLock { $0.swallowedKeyCodes.removeAll() }
    NSLog("Summon: Event Tap entfernt")
  }

  private func install() {
    guard AXIsProcessTrusted() else { return }

    let thread = TapThread(owner: self)
    guard thread.createPort() else { return }
    thread.start()
    self.thread = thread
    NSLog("Summon: Event Tap aktiv")
  }

  // MARK: - Callback (Tap-Thread)

  fileprivate func handle(
    type: CGEventType, event: CGEvent, port: CFMachPort
  ) -> Unmanaged<CGEvent>? {
    switch type {
    case .tapDisabledByTimeout, .tapDisabledByUserInput:
      CGEvent.tapEnable(tap: port, enable: true)
      return Unmanaged.passUnretained(event)

    case .keyDown:
      let keyCode = event.getIntegerValueField(.keyboardEventKeycode)
      let combo = Combo(keyCode: UInt32(keyCode), modifiers: Self.carbonModifiers(of: event.flags))

      let id: UInt32? = state.withLock { state in
        guard let id = state.lookup[combo] else { return nil }
        state.swallowedKeyCodes.insert(keyCode)
        return id
      }
      guard let id else { return Unmanaged.passUnretained(event) }

      // Gehaltene Taste: weiter schlucken, aber nur einmal auslösen (wie Carbon-Hotkeys).
      if event.getIntegerValueField(.keyboardEventAutorepeat) == 0 {
        DispatchQueue.main.async { [weak self] in self?.onMatch?(id) }
      }
      return nil

    case .keyUp:
      let keyCode = event.getIntegerValueField(.keyboardEventKeycode)
      let wasSwallowed = state.withLock { $0.swallowedKeyCodes.remove(keyCode) != nil }
      return wasSwallowed ? nil : Unmanaged.passUnretained(event)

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

// MARK: - Tap-Thread

/// Eigener Thread mit eigenem Run Loop, auf dem der Callback des Taps läuft.
private final class TapThread: Thread {
  /// Der Tap gehört zum HotKeyCenter-Singleton und lebt so lange wie die App.
  private unowned let owner: HotKeyEventTap
  private(set) var port: CFMachPort!

  private let runLoopLock = Locked<CFRunLoop?>(nil)
  private var isStopped = false

  init(owner: HotKeyEventTap) {
    self.owner = owner
    super.init()
    name = "Summon Event Tap"
    qualityOfService = .userInteractive
  }

  /// Legt den Tap an. Klappt nur mit Freigabe unter Bedienungshilfen.
  func createPort() -> Bool {
    let mask = CGEventMask(
      (1 << CGEventType.keyDown.rawValue) | (1 << CGEventType.keyUp.rawValue))

    port = CGEvent.tapCreate(
      tap: .cgSessionEventTap,
      place: .headInsertEventTap,
      options: .defaultTap,
      eventsOfInterest: mask,
      callback: { _, type, event, userInfo in
        // Solange der Thread läuft, hält er sich selbst am Leben.
        let thread = Unmanaged<TapThread>.fromOpaque(userInfo!).takeUnretainedValue()
        return thread.owner.handle(type: type, event: event, port: thread.port)
      },
      userInfo: Unmanaged.passUnretained(self).toOpaque())
    return port != nil
  }

  override func main() {
    let runLoop = CFRunLoopGetCurrent()!
    let source = CFMachPortCreateRunLoopSource(nil, port, 0)
    CFRunLoopAddSource(runLoop, source, .commonModes)
    CGEvent.tapEnable(tap: port, enable: true)

    // `stop()` kann schon vor diesem Punkt aufgerufen worden sein.
    let shouldRun = runLoopLock.withLock { stored -> Bool in
      stored = runLoop
      return !isStopped
    }
    if shouldRun { CFRunLoopRun() }

    CGEvent.tapEnable(tap: port, enable: false)
    CFRunLoopRemoveSource(runLoop, source, .commonModes)
    CFMachPortInvalidate(port)
  }

  /// Beendet den Run Loop; danach werden Tap und Quelle auf dem Thread selbst aufgeräumt.
  func stop() {
    runLoopLock.withLock { runLoop in
      isStopped = true
      if let runLoop { CFRunLoopStop(runLoop) }
    }
  }
}

// MARK: - Lock

/// Minimaler Mutex für Werte, die Main- und Tap-Thread teilen. `OSAllocatedUnfairLock` gibt
/// es erst ab macOS 13, Summon unterstützt macOS 12.
private final class Locked<Value> {
  private var value: Value
  private let lock = NSLock()

  init(_ value: Value) { self.value = value }

  func withLock<Result>(_ body: (inout Value) -> Result) -> Result {
    lock.lock()
    defer { lock.unlock() }
    return body(&value)
  }
}
