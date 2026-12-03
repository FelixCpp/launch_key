import AppKit
import FlutterMacOS

/// Verbindet die von Pigeon generierte Schnittstelle (`ShortcutConflictsApi.g.swift`, Quelle:
/// `pigeons/shortcut_conflicts_api.dart`) mit dem `ShortcutConflictScanner`.
///
/// `scan` ist `async` und läuft auf dem globalen Executor – die AX-Anfragen an andere Apps
/// blockieren den Main Thread nicht.
final class ShortcutConflictsChannel: ShortcutConflictsHostApi {
  init(binaryMessenger: FlutterBinaryMessenger) {
    ShortcutConflictsHostApiSetup.setUp(binaryMessenger: binaryMessenger, api: self)
  }

  // MARK: - ShortcutConflictsHostApi

  func isAccessibilityTrusted() throws -> Bool {
    return ShortcutConflictScanner.isTrusted
  }

  func requestAccessibility() throws {
    ShortcutConflictScanner.requestTrust()
  }

  func scan(shortcuts: [ConflictQueryDto]) async throws -> [ShortcutConflictDto] {
    return await ShortcutConflictScanner.scan(shortcuts)
  }
}
