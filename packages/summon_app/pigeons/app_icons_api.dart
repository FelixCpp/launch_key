import 'package:pigeon/pigeon.dart';

@ConfigurePigeon(
  PigeonOptions(
    dartOut: 'lib/src/platform_models/app_icons_api.g.dart',
    swiftOut: 'macos/Runner/AppIconsApi.g.swift',
    // PigeonError is already defined in HotKeysApi.g.swift (same Swift module).
    swiftOptions: SwiftOptions(includeErrorClass: false),
    dartPackageName: 'summon',
  ),
)
@HostApi()
abstract class AppIconsHostApi {
  /// PNG-encoded icon of the app at [appPath], rendered at [size] px
  /// (logical size × devicePixelRatio). Null if no icon could be produced.
  @async
  Uint8List? getAppIcon(String appPath, int size);
}
