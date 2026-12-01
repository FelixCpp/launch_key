import Cocoa
import FlutterMacOS

@main
class AppDelegate: FlutterAppDelegate {
  private var menuBarController: MenuBarController?

  override func applicationWillFinishLaunching(_ notification: Notification) {
    super.applicationWillFinishLaunching(notification)

    // Summon hat kein Hauptfenster: Status-Item, Panel und Engine hängen am Controller.
    menuBarController = MenuBarController()
  }

  /// Das Panel wird nur ausgeblendet, nicht geschlossen. Beendet wird Summon ausschließlich
  /// über das Menü des Status-Items oder den Knopf im Panel.
  override func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
    return false
  }

  override func applicationSupportsSecureRestorableState(_ app: NSApplication) -> Bool {
    return true
  }
}
