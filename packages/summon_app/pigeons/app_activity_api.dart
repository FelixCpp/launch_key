import 'package:pigeon/pigeon.dart';

@ConfigurePigeon(
  PigeonOptions(
    dartOut: 'lib/src/platform_models/app_activity_api.g.dart',
    swiftOut: 'macos/Runner/AppActivityApi.g.swift',
    // PigeonError is already defined in HotKeysApi.g.swift (same Swift module).
    swiftOptions: SwiftOptions(includeErrorClass: false),
    dartPackageName: 'summon',
  ),
)
@HostApi()
abstract class AppActivityHostApi {
  /// Schaltet Summon aktiv (`true`) oder stumm (`false`). Stumm bleiben alle Hotkeys
  /// registriert, Tastendrücke werden aber still geschluckt, statt Apps zu starten.
  void setActive(bool isActive);
}
