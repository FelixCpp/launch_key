import Carbon.HIToolbox
import FlutterMacOS

/// Verbindet die von Pigeon generierte Schnittstelle (`HotKeysApi.g.swift`, Quelle:
/// `pigeons/hotkeys_api.dart`) mit dem `HotKeyCenter`.
final class HotKeyChannel: HotKeysHostApi {
  private let flutterApi: HotKeysFlutterApi

  init(binaryMessenger: FlutterBinaryMessenger) {
    flutterApi = HotKeysFlutterApi(binaryMessenger: binaryMessenger)
    HotKeysHostApiSetup.setUp(binaryMessenger: binaryMessenger, api: self)

    HotKeyCenter.shared.onHotKeyPressed = { [flutterApi] id in
      Task { @MainActor in
        // Fehler ignorieren: Hat Dart (noch) keinen Handler registriert, ist das kein Problem.
        try? await flutterApi.onHotKeyPressed(shortcutId: Int64(id))
      }
    }
  }

  // MARK: - HotKeysHostApi

  func sync(shortcuts: [ShortcutDto]) throws -> [ShortcutSyncErrorDto] {
    var specs: [UInt32: HotKeySpec] = [:]
    for shortcut in shortcuts {
      guard let id = UInt32(exactly: shortcut.id) else {
        throw PigeonError(
          code: "invalid_id", message: "Shortcut-ID \(shortcut.id) passt nicht in UInt32",
          details: nil)
      }
      specs[id] = HotKeySpec(
        letter: shortcut.letter,
        modifiers: Self.modifiers(of: shortcut),
        applicationPath: shortcut.applicationPath)
    }

    return Self.dtos(for: HotKeyCenter.shared.sync(specs))
  }

  func setSuspended(suspended: Bool) throws -> [ShortcutSyncErrorDto] {
    return Self.dtos(for: HotKeyCenter.shared.setSuspended(suspended))
  }

  // MARK: - Mapping

  private static func modifiers(of shortcut: ShortcutDto) -> UInt32 {
    var modifiers: UInt32 = 0
    if shortcut.isCmd { modifiers |= UInt32(cmdKey) }
    if shortcut.isShift { modifiers |= UInt32(shiftKey) }
    if shortcut.isCtrl { modifiers |= UInt32(controlKey) }
    if shortcut.isOption { modifiers |= UInt32(optionKey) }
    return modifiers
  }

  private static func dtos(for errors: [UInt32: HotKeyError]) -> [ShortcutSyncErrorDto] {
    return errors
      .sorted { $0.key < $1.key }
      .map { id, error in dto(for: error, shortcutId: id) }
  }

  private static func dto(for error: HotKeyError, shortcutId: UInt32) -> ShortcutSyncErrorDto {
    let id = Int64(shortcutId)
    switch error {
    case .unknownKey:
      return ShortcutSyncErrorDto(shortcutId: id, type: .unknownKey)
    case .alreadyTaken:
      return ShortcutSyncErrorDto(shortcutId: id, type: .alreadyTaken)
    case .osStatus(let status):
      return ShortcutSyncErrorDto(shortcutId: id, type: .system, osStatus: Int64(status))
    }
  }
}
