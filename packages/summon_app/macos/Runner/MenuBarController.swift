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
    /// Ausblenden wie bei System-Menüs: kurz ausfaden statt hart verschwinden.
    static let fadeOutDuration: TimeInterval = 0.15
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
  private let applicationLocatorChannel: ApplicationLocatorChannel
  private let shortcutConflictsChannel: ShortcutConflictsChannel

  /// Anzahl der gerade offenen eigenen Systemdialoge.
  private var systemDialogCount = 0

  /// Beobachter, die nur bei sichtbarem Panel aktiv sind (siehe `startDismissMonitors()`).
  private var globalClickMonitor: Any?
  private var menuTrackingObserver: NSObjectProtocol?
  private var spaceChangeObserver: NSObjectProtocol?

  /// Zählt jedes Ein- und Ausblenden hoch. Ein laufendes Ausfaden prüft damit, ob das Panel
  /// zwischenzeitlich wieder geöffnet wurde, und lässt es dann stehen.
  private var visibilityGeneration = 0

  /// Gilt aus Sicht des Nutzers als offen – auch während das Panel noch ausfadet und
  /// `panel.isVisible` deshalb noch `true` liefert.
  private var isPanelShown = false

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
    applicationLocatorChannel = ApplicationLocatorChannel(binaryMessenger: binaryMessenger)
    shortcutConflictsChannel = ShortcutConflictsChannel(binaryMessenger: binaryMessenger)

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
    if isPanelShown {
      hidePanel()
    } else {
      showPanel()
    }
  }

  func showPanel() {
    visibilityGeneration += 1
    let wasShown = isPanelShown
    isPanelShown = true

    panel.setFrameOrigin(panelOrigin())
    panel.alphaValue = 1.0
    // Wurde Summon beim letzten Schließen versteckt (siehe `hidePanel()`), muss die App erst
    // wieder sichtbar werden – sonst bliebe auch das Panel unsichtbar.
    if NSApp.isHidden {
      NSApp.unhideWithoutActivation()
    }
    // Ohne Aktivierung bliebe die Tastatur bei der vorherigen App – Summon ist als
    // Menüleisten-App (`LSUIElement`) sonst nie vorne.
    NSApp.activate(ignoringOtherApps: true)
    panel.makeKeyAndOrderFront(nil)
    panel.invalidateShadow()
    statusItem.button?.highlight(true)
    startDismissMonitors()

    if !wasShown {
      menuBarChannel.notifyPanelVisibility(isVisible: true)
    }
  }

  func hidePanel() {
    guard isPanelShown else { return }

    visibilityGeneration += 1
    let generation = visibilityGeneration
    isPanelShown = false

    stopDismissMonitors()
    statusItem.button?.highlight(false)
    menuBarChannel.notifyPanelVisibility(isVisible: false)

    // Wie bei System-Menüs: Ist Summon beim Schließen noch die aktive App (Escape, Klick auf
    // das eigene Symbol, fremdes Menüleisten-Symbol), bekommt die zuvor aktive App den Fokus
    // zurück. Sonst landen Tastatureingaben im Nichts, bis der Nutzer irgendwo hinklickt.
    let shouldReturnFocus = NSApp.isActive && systemDialogCount == 0

    NSAnimationContext.runAnimationGroup({ context in
      context.duration = Metrics.fadeOutDuration
      panel.animator().alphaValue = 0.0
    }, completionHandler: { [weak self] in
      guard let self, self.visibilityGeneration == generation else { return }

      self.panel.orderOut(nil)
      self.panel.alphaValue = 1.0
      if shouldReturnFocus && NSApp.isActive {
        // `hide` statt `deactivate`: Nur so aktiviert macOS zuverlässig die vorherige App.
        NSApp.hide(nil)
      }
    })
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

  /// Fremde Menüleisten-Symbole und Menüs aktivieren ihre App oft nicht – Summon verliert
  /// dann nie den Fokus und `didResignActiveNotification` bleibt aus. System-Popover und
  /// -Menüs schließen sich trotzdem; diese Beobachter bilden das nach.
  private func startDismissMonitors() {
    guard globalClickMonitor == nil else { return }

    // Globale Monitore sehen nur Ereignisse, die an andere Apps gehen – Klicks ins Panel
    // oder auf das eigene Symbol kommen hier also nicht an. Für Mausereignisse braucht es
    // anders als für Tastaturereignisse keine Bedienungshilfen-Freigabe.
    globalClickMonitor = NSEvent.addGlobalMonitorForEvents(
      matching: [.leftMouseDown, .rightMouseDown, .otherMouseDown]
    ) { [weak self] _ in
      self?.dismissForExternalInteraction()
    }

    // Wird systemweit gesendet, sobald irgendein Menü aufgeht – auch per Tastatur oder
    // VoiceOver, wo kein Mausklick zu sehen ist.
    menuTrackingObserver = DistributedNotificationCenter.default().addObserver(
      forName: Notification.Name("com.apple.HIToolbox.beginMenuTrackingNotification"),
      object: nil, queue: .main
    ) { [weak self] _ in
      self?.dismissForExternalInteraction()
    }

    // Das Panel ist auf allen Spaces sichtbar; beim Wechsel (Wischgeste, Mission Control)
    // soll es aber nicht mitwandern, sondern sich wie ein Menü schließen.
    spaceChangeObserver = NSWorkspace.shared.notificationCenter.addObserver(
      forName: NSWorkspace.activeSpaceDidChangeNotification, object: nil, queue: .main
    ) { [weak self] _ in
      self?.dismissForExternalInteraction()
    }
  }

  private func stopDismissMonitors() {
    if let globalClickMonitor {
      NSEvent.removeMonitor(globalClickMonitor)
    }
    if let menuTrackingObserver {
      DistributedNotificationCenter.default().removeObserver(menuTrackingObserver)
    }
    if let spaceChangeObserver {
      NSWorkspace.shared.notificationCenter.removeObserver(spaceChangeObserver)
    }
    globalClickMonitor = nil
    menuTrackingObserver = nil
    spaceChangeObserver = nil
  }

  private func dismissForExternalInteraction() {
    // Der Dateidialog läuft in der Sandbox in einem fremden Prozess – Klicks darin dürfen
    // das Panel nicht schließen.
    guard systemDialogCount == 0 else { return }
    hidePanel()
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
