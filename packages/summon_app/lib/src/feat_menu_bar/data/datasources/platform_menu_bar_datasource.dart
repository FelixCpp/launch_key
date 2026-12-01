import 'dart:async';

import '../../../platform_models/menu_bar_api.g.dart';

/// Gegenstück zu `MenuBarChannel.swift`: steuert die Menüleisten-App und empfängt
/// deren Zustandswechsel.
class PlatformMenuBarDatasource() implements MenuBarFlutterApi {
  final _api = MenuBarHostApi();
  final _visibilityController = StreamController<bool>.broadcast();

  this {
    MenuBarFlutterApi.setUp(this);
  }

  Future<void> quitApp() {
    return _api.quitApp();
  }

  Stream<bool> observePanelVisibility() {
    return _visibilityController.stream;
  }

  // MARK: - MenuBarFlutterApi

  @override
  void onPanelVisibilityChanged(bool isVisible) {
    _visibilityController.add(isVisible);
  }

  Future<void> close() {
    MenuBarFlutterApi.setUp(null);
    return _visibilityController.close();
  }
}
