import '../../../platform_models/installed_apps_api.g.dart';

class PlatformAppLibraryDatasource() {
  final _api = InstalledAppsHostApi();

  Future<List<InstalledAppDto>> fetchInstalledApps() {
    return _api.getInstalledApps();
  }
}
