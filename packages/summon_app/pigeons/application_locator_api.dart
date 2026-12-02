import 'package:pigeon/pigeon.dart';

@ConfigurePigeon(
  PigeonOptions(
    dartOut: 'lib/src/platform_models/application_locator_api.g.dart',
    swiftOut: 'macos/Runner/ApplicationLocatorApi.g.swift',
    // PigeonError is already defined in HotKeysApi.g.swift (same Swift module).
    swiftOptions: SwiftOptions(includeErrorClass: false),
    dartPackageName: 'summon',
  ),
)
@HostApi()
abstract class ApplicationLocatorHostApi {
  /// Aktueller Pfad der App mit [bundleId], laut LaunchServices.
  ///
  /// Null, wenn keine App mit dieser Bundle-ID auf dem System liegt.
  @async
  String? locateApplication(String bundleId);
}
