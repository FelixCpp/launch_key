import Foundation
import FlutterMacOS

/// Verbindet die von Pigeon generierte Schnittstelle (`InstalledAppsApi.g.swift`, Quelle:
/// `pigeons/installed_apps_api.dart`) mit dem Dateisystem.
///
/// Die Methode ist `async` und nicht an den MainActor gebunden, läuft also auf dem
/// globalen Executor – der Dateisystem-Scan blockiert den Main Thread nicht.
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

  // MARK: - Helpers

  private static func displayName(of url: URL) -> String {
    let name = FileManager.default.displayName(atPath: url.path)
    return name.hasSuffix(".app") ? String(name.dropLast(4)) : name
  }
}
