import AppKit
import FlutterMacOS
import UniformTypeIdentifiers

/// Verbindet die von Pigeon generierte Schnittstelle (`InstalledAppsApi.g.swift`, Quelle:
/// `pigeons/installed_apps_api.dart`) mit dem Dateisystem.
///
/// `getInstalledApps` ist `async` und nicht an den MainActor gebunden, läuft also auf dem
/// globalen Executor – der Dateisystem-Scan blockiert den Main Thread nicht. `pickApp` muss
/// dagegen auf dem Main Thread laufen und delegiert an `AppPickerPanel`.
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

  func pickApp() async throws -> InstalledAppDto? {
    guard let url = await AppPickerPanel.selectApplication() else { return nil }

    let path = url.resolvingSymlinksInPath().path
    guard let bundleId = Bundle(url: url)?.bundleIdentifier else {
      throw PigeonError(
        code: "missing-bundle-id",
        message: "Das ausgewählte Bundle hat keinen Bundle Identifier: \(path)",
        details: nil)
    }

    return InstalledAppDto(name: Self.displayName(of: url), bundleId: bundleId, path: path)
  }

  // MARK: - Helpers

  private static func displayName(of url: URL) -> String {
    let name = FileManager.default.displayName(atPath: url.path)
    return name.hasSuffix(".app") ? String(name.dropLast(4)) : name
  }
}

/// Dateidialog zur Auswahl eines App-Bundles.
@MainActor
private enum AppPickerPanel {
  /// Zeigt den Dialog und liefert die ausgewählte App – oder nil bei Abbruch.
  static func selectApplication() async -> URL? {
    let panel = NSOpenPanel()
    panel.canChooseFiles = true
    panel.canChooseDirectories = false
    panel.allowsMultipleSelection = false
    // .app-Bundles sind Ordner; ohne das hier würde der Dialog in sie hineinnavigieren,
    // statt sie auswählbar zu machen.
    panel.treatsFilePackagesAsDirectories = false
    panel.allowedContentTypes = [.applicationBundle]
    panel.directoryURL = URL(fileURLWithPath: "/Applications")
    panel.message = "Wähle die App, die du per Shortcut starten möchtest."
    panel.prompt = "Auswählen"

    // Wird Summon per Hotkey aus dem Hintergrund geholt, ist der Prozess nicht zwingend aktiv –
    // ohne Aktivierung könnte das Panel hinter anderen Fenstern landen.
    NSApp.activate(ignoringOtherApps: true)

    // In der Sandbox läuft der Dateidialog in einem eigenen Prozess; Summon gilt solange als
    // inaktiv. Ohne diese Klammer würde das Menüleisten-Panel dahinter verschwinden.
    MenuBarController.shared?.beginSystemDialog()
    defer { MenuBarController.shared?.endSystemDialog() }

    // `begin` öffnet das Panel als eigenständiges, frei verschiebbares Fenster. Ein
    // `beginSheetModal(for:)` würde es dagegen an das Flutter-Fenster koppeln.
    let response: NSApplication.ModalResponse = await withCheckedContinuation { continuation in
      panel.begin { continuation.resume(returning: $0) }
    }

    return response == .OK ? panel.urls.first : nil
  }
}
