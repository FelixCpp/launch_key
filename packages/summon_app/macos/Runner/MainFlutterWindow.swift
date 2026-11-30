import Cocoa
import FlutterMacOS

class MainFlutterWindow: NSWindow {
  private var hotKeyChannel: HotKeyChannel?
  private var installedAppsChannel: InstalledAppsChannel?

  override func awakeFromNib() {
    let flutterViewController = FlutterViewController()
    let windowFrame = self.frame
    self.contentViewController = flutterViewController
    self.setFrame(windowFrame, display: true)

    RegisterGeneratedPlugins(registry: flutterViewController)
    hotKeyChannel = HotKeyChannel(binaryMessenger: flutterViewController.engine.binaryMessenger)
    installedAppsChannel = InstalledAppsChannel(
      binaryMessenger: flutterViewController.engine.binaryMessenger)

    super.awakeFromNib()
  }
}
