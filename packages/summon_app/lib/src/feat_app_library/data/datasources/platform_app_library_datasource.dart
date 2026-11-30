import '../../../platform_models/installed_apps_api.g.dart';

class PlatformAppLibraryDatasource() {
  final _api = InstalledAppsHostApi();

  Future<List<InstalledAppDto>> fetchInstalledApps() {
    return _api.getInstalledApps();
  }

  /// Null, wenn der Dateidialog abgebrochen wurde.
  Future<InstalledAppDto?> pickApp() {
    return _api.pickApp();
  }
}
