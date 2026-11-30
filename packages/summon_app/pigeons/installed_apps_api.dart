import 'package:pigeon/pigeon.dart';

@ConfigurePigeon(
  PigeonOptions(
    dartOut: 'lib/src/platform_models/installed_apps_api.g.dart',
    swiftOut: 'macos/Runner/InstalledAppsApi.g.swift',
    // PigeonError is already defined in HotKeysApi.g.swift (same Swift module).
    swiftOptions: SwiftOptions(includeErrorClass: false),
    dartPackageName: 'summon',
  ),
)
class InstalledAppDto {
  const InstalledAppDto({
    required this.name,
    required this.bundleId,
    required this.path,
  });

  final String name;
  final String bundleId;
  final String path;
}

@HostApi()
abstract class InstalledAppsHostApi {
  @async
  List<InstalledAppDto> getInstalledApps();

  /// Öffnet einen Dateidialog zur Auswahl eines App-Bundles.
  ///
  /// Null, wenn der Dialog abgebrochen wurde.
  @async
  InstalledAppDto? pickApp();
}

