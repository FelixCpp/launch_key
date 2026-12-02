import AppKit
import FlutterMacOS

/// Verbindet die von Pigeon generierte Schnittstelle (`ApplicationLocatorApi.g.swift`, Quelle:
/// `pigeons/application_locator_api.dart`) mit `NSWorkspace`.
///
/// Die Methode ist `async` und nicht an den MainActor gebunden, läuft also auf dem
/// globalen Executor – die LaunchServices-Abfrage blockiert den Main Thread nicht.
final class ApplicationLocatorChannel: ApplicationLocatorHostApi {
  init(binaryMessenger: FlutterBinaryMessenger) {
    ApplicationLocatorHostApiSetup.setUp(binaryMessenger: binaryMessenger, api: self)
  }

  // MARK: - ApplicationLocatorHostApi

  func locateApplication(bundleId: String) async throws -> String? {
    guard let url = NSWorkspace.shared.urlForApplication(withBundleIdentifier: bundleId) else {
      return nil
    }

    // Die LaunchServices-Datenbank kann nach dem Löschen einer App noch eine Weile auf den
    // alten Pfad zeigen – deshalb zusätzlich prüfen, ob dort wirklich etwas liegt.
    let path = url.resolvingSymlinksInPath().path
    return FileManager.default.fileExists(atPath: path) ? path : nil
  }
}
