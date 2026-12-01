import Cocoa
import FlutterMacOS

/// Summon lebt in der Menüleiste: Dieser Controller besitzt das Status-Item, das Panel
/// dahinter und die Flutter-Engine.
///
/// Die Engine startet mit der App und läuft auch bei geschlossenem Panel weiter – nur so
/// bleiben die globalen Hotkeys registriert, ohne dass ein Fenster offen sein muss.
/// Alle Methoden müssen auf dem Main-Thread aufgerufen werden.
final class MenuBarController: NSObject, NSMenuDelegate {
  /// Zugriff für Code, der das Panel offen halten muss, während Summon kurzzeitig die
  /// Aktivierung verliert (siehe `beginSystemDialog()`).
  private(set) static var shared: MenuBarController?

  private enum Metrics {
    static let panelSize = NSSize(width: 400.0, height: 560.0)
    /// Abstand zur Menüleiste und zum Bildschirmrand.
    static let margin: CGFloat = 8.0
  }

  private let engine: FlutterEngine
  private let viewController: FlutterViewController
  private let panel: SummonPanel
  private let statusItem: NSStatusItem

  private let hotKeyChannel: HotKeyChannel
  private let installedAppsChannel: InstalledAppsChannel
  private let appIconsChannel: AppIconsChannel
  private let menuBarChannel: MenuBarChannel
  private let appActivityChannel: AppActivityChannel

  /// Anzahl der gerade offenen eigenen Systemdialoge.
  private var systemDialogCount = 0

  override init() {
    engine = FlutterEngine(name: "summon", project: nil, allowHeadlessExecution: true)

    // Die Kanäle entstehen vor dem Start der Engine: Dart meldet direkt beim Hochfahren
    // seine Shortcuts an und darf dabei nicht ins Leere rufen.
    let binaryMessenger = engine.binaryMessenger
    hotKeyChannel = HotKeyChannel(binaryMessenger: binaryMessenger)
    installedAppsChannel = InstalledAppsChannel(binaryMessenger: binaryMessenger)
    appIconsChannel = AppIconsChannel(binaryMessenger: binaryMessenger)
    menuBarChannel = MenuBarChannel(binaryMessenger: binaryMessenger)
    appActivityChannel = AppActivityChannel(binaryMessenger: binaryMessenger)

    engine.run(withEntrypoint: nil)
    RegisterGeneratedPlugins(registry: engine)

    viewController = FlutterViewController(engine: engine, nibName: nil, bundle: nil)
    panel = SummonPanel(contentViewController: viewController, size: Metrics.panelSize)
    statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)

    super.init()

    menuBarChannel.onQuitRequested = { NSApp.terminate(nil) }
    panel.onCancel = { [weak self] in self?.hidePanel() }

    setUpStatusItem()
    observeDeactivation()

    Self.shared = self
  }

  // MARK: - Panel

  func togglePanel() {
    if panel.isVisible {
      hidePanel()
    } else {
      showPanel()
    }
  }

  func showPanel() {
    panel.setFrameOrigin(panelOrigin())
    // Ohne Aktivierung bliebe die Tastatur bei der vorherigen App – Summon ist als
    // Menüleisten-App (`LSUIElement`) sonst nie vorne.
    NSApp.activate(ignoringOtherApps: true)
    panel.makeKeyAndOrderFront(nil)
    panel.invalidateShadow()
    statusItem.button?.highlight(true)
    menuBarChannel.notifyPanelVisibility(isVisible: true)
  }

  func hidePanel() {
    guard panel.isVisible else { return }

    panel.orderOut(nil)
    statusItem.button?.highlight(false)
    menuBarChannel.notifyPanelVisibility(isVisible: false)
  }

  /// Klammert einen eigenen Systemdialog (z. B. die Dateiauswahl). In der Sandbox läuft
  /// der Dateidialog in einem fremden Prozess, Summon gilt währenddessen als inaktiv –
  /// ohne diese Klammer würde das Panel samt angefangenem Flow verschwinden.
  func beginSystemDialog() {
    systemDialogCount += 1
  }

  func endSystemDialog() {
    systemDialogCount = max(0, systemDialogCount - 1)
    if systemDialogCount == 0 && !NSApp.isActive {
      hidePanel()
    }
  }

  /// Links unter dem Menüleisten-Symbol, aber immer vollständig auf dem Bildschirm.
  private func panelOrigin() -> NSPoint {
    let size = Metrics.panelSize

    guard let button = statusItem.button, let buttonWindow = button.window else {
      let screenFrame = NSScreen.main?.visibleFrame ?? NSRect(origin: .zero, size: size)
      return NSPoint(
        x: screenFrame.maxX - size.width - Metrics.margin,
        y: screenFrame.maxY - size.height - Metrics.margin)
    }

    let buttonFrame = buttonWindow.convertToScreen(button.convert(button.bounds, to: nil))
    let screenFrame = (buttonWindow.screen ?? NSScreen.main)?.visibleFrame ?? buttonFrame

    let centeredX = buttonFrame.midX - size.width / 2.0
    let maxX = screenFrame.maxX - size.width - Metrics.margin
    let minX = screenFrame.minX + Metrics.margin

    return NSPoint(
      x: min(max(centeredX, minX), max(minX, maxX)),
      y: buttonFrame.minY - size.height - Metrics.margin)
  }

  private func observeDeactivation() {
    // Klick außerhalb des Panels (andere App, Schreibtisch, Dock) blendet es aus.
    NotificationCenter.default.addObserver(
      forName: NSApplication.didResignActiveNotification, object: nil, queue: .main
    ) { [weak self] _ in
      guard let self, self.systemDialogCount == 0 else { return }
      self.hidePanel()
    }
  }

  // MARK: - Status-Item

  private func setUpStatusItem() {
    guard let button = statusItem.button else { return }

    button.image = NSImage(systemSymbolName: "command", accessibilityDescription: "Summon")
    button.image?.isTemplate = true
    button.toolTip = "Summon"
    button.target = self
    button.action = #selector(statusItemClicked)
    button.sendAction(on: [.leftMouseUp, .rightMouseUp])
  }

  @objc private func statusItemClicked() {
    let event = NSApp.currentEvent
    let isSecondaryClick =
      event?.type == .rightMouseUp || event?.modifierFlags.contains(.control) == true

    if isSecondaryClick {
      showStatusItemMenu()
    } else {
      togglePanel()
    }
  }

  /// Das Menü hängt nur für die Dauer des Klicks am Status-Item: Bliebe es gesetzt, würde
  /// macOS auch den Linksklick als „Menü öffnen“ behandeln.
  private func showStatusItemMenu() {
    let menu = NSMenu()
    menu.delegate = self
    menu.addItem(
      withTitle: "Summon öffnen", action: #selector(openPanelFromMenu), keyEquivalent: ""
    ).target = self
    menu.addItem(.separator())
    menu.addItem(
      withTitle: "Summon beenden", action: #selector(quitFromMenu), keyEquivalent: "q"
    ).target = self

    statusItem.menu = menu
    statusItem.button?.performClick(nil)
  }

  @objc private func openPanelFromMenu() {
    showPanel()
  }

  @objc private func quitFromMenu() {
    NSApp.terminate(nil)
  }

  // MARK: - NSMenuDelegate

  func menuDidClose(_ menu: NSMenu) {
    statusItem.menu = nil
  }
}
