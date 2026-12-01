import 'package:pigeon/pigeon.dart';

@ConfigurePigeon(
  PigeonOptions(
    dartOut: 'lib/src/platform_models/menu_bar_api.g.dart',
    swiftOut: 'macos/Runner/MenuBarApi.g.swift',
    // PigeonError is already defined in HotKeysApi.g.swift (same Swift module).
    swiftOptions: SwiftOptions(includeErrorClass: false),
    dartPackageName: 'summon',
  ),
)
@HostApi()
abstract class MenuBarHostApi {
  /// Beendet Summon vollständig, also inklusive der registrierten Hotkeys.
  void quitApp();
}

@FlutterApi()
abstract class MenuBarFlutterApi {
  /// Meldet, ob das Panel hinter dem Menüleisten-Symbol gerade sichtbar ist.
  void onPanelVisibilityChanged(bool isVisible);
}
