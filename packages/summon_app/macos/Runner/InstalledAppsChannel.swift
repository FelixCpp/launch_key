import AppKit
import FlutterMacOS

/// Verbindet die von Pigeon generierte Schnittstelle (`InstalledAppsApi.g.swift`, Quelle:
/// `pigeons/installed_apps_api.dart`) mit dem Dateisystem bzw. `NSWorkspace`.
///
/// Die Methoden sind `async` und nicht an den MainActor gebunden, laufen also auf dem
/// globalen Executor – Dateisystem-Scan und Icon-Rendering blockieren den Main Thread nicht.
final class InstalledAppsChannel: InstalledAppsHostApi {
  init(binaryMessenger: FlutterBinaryMessenger) {
    InstalledAppsHostApiSetup.setUp(binaryMessenger: binaryMessenger, api: self)
  }

  private static let searchRoots: [URL] = [
    URL(fileURLWithPath: "/Applications"),
    URL(fileURLWithPath: "/System/Applications"),
    // Im Sandbox-Modus zeigt das auf den Container; fehlende Ordner werden einfach übersprungen.
    FileManager.default.homeDirectoryForCurrentUser.appendingPathComponent("Applications"),
  ]

  // MARK: - InstalledAppsHostApi

  func getInstalledApps() async throws -> [InstalledAppDto] {
    let fileManager = FileManager.default
    var seenPaths = Set<String>()
    var apps: [InstalledAppDto] = []

    for root in Self.searchRoots {
      // Findet auch Apps in Unterordnern (z. B. /Applications/Utilities),
      // steigt aber nicht in .app-Bundles hinab.
      guard
        let enumerator = fileManager.enumerator(
          at: root,
          includingPropertiesForKeys: nil,
          options: [.skipsHiddenFiles, .skipsPackageDescendants])
      else { continue }

      for case let url as URL in enumerator where url.pathExtension == "app" {
        let path = url.resolvingSymlinksInPath().path
        guard seenPaths.insert(path).inserted,
          let bundleId = Bundle(url: url)?.bundleIdentifier
        else { continue }

        apps.append(InstalledAppDto(name: Self.displayName(of: url), bundleId: bundleId, path: path))
      }
    }

    return apps.sorted { $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedAscending }
  }

  func getAppIcon(appPath: String, size: Int64) async throws -> FlutterStandardTypedData? {
    guard size > 0, FileManager.default.fileExists(atPath: appPath) else { return nil }
    let pixels = Int(size)
    let icon = NSWorkspace.shared.icon(forFile: appPath)

    guard
      let context = CGContext(
        data: nil, width: pixels, height: pixels, bitsPerComponent: 8, bytesPerRow: 0,
        space: CGColorSpace(name: CGColorSpace.sRGB)!,
        bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)
    else { return nil }

    // NSGraphicsContext ist thread-lokal, daher ist das Zeichnen hier abseits des Main Threads ok.
    NSGraphicsContext.saveGraphicsState()
    NSGraphicsContext.current = NSGraphicsContext(cgContext: context, flipped: false)
    icon.draw(in: NSRect(x: 0, y: 0, width: pixels, height: pixels))
    NSGraphicsContext.restoreGraphicsState()

    guard let cgImage = context.makeImage(),
      let png = NSBitmapImageRep(cgImage: cgImage).representation(using: .png, properties: [:])
    else { return nil }

    return FlutterStandardTypedData(bytes: png)
  }

  // MARK: - Helpers

  private static func displayName(of url: URL) -> String {
    let name = FileManager.default.displayName(atPath: url.path)
    return name.hasSuffix(".app") ? String(name.dropLast(4)) : name
  }
}
