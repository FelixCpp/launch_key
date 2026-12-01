import FlutterMacOS

/// Verbindet die von Pigeon generierte Schnittstelle (`AppActivityApi.g.swift`, Quelle:
/// `pigeons/app_activity_api.dart`) mit dem `HotKeyCenter`.
final class AppActivityChannel: AppActivityHostApi {
  init(binaryMessenger: FlutterBinaryMessenger) {
    AppActivityHostApiSetup.setUp(binaryMessenger: binaryMessenger, api: self)
  }

  // MARK: - AppActivityHostApi

  func setActive(isActive: Bool) throws {
    HotKeyCenter.shared.isMuted = !isActive
  }
}
