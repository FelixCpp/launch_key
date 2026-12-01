import FlutterMacOS

/// Verbindet die von Pigeon generierte Schnittstelle (`MenuBarApi.g.swift`, Quelle:
/// `pigeons/menu_bar_api.dart`) mit der Menüleisten-App.
final class MenuBarChannel: MenuBarHostApi {
  /// Wird gesetzt, sobald der `MenuBarController` steht (Dart kann erst danach rufen).
  var onQuitRequested: (() -> Void)?

  private let flutterApi: MenuBarFlutterApi

  init(binaryMessenger: FlutterBinaryMessenger) {
    flutterApi = MenuBarFlutterApi(binaryMessenger: binaryMessenger)
    MenuBarHostApiSetup.setUp(binaryMessenger: binaryMessenger, api: self)
  }

  /// Meldet Dart das Ein- bzw. Ausblenden des Panels.
  func notifyPanelVisibility(isVisible: Bool) {
    Task { @MainActor [flutterApi] in
      // Fehler ignorieren: Läuft Dart noch nicht, ist die Nachricht entbehrlich.
      try? await flutterApi.onPanelVisibilityChanged(isVisible: isVisible)
    }
  }

  // MARK: - MenuBarHostApi

  func quitApp() throws {
    onQuitRequested?()
  }
}
