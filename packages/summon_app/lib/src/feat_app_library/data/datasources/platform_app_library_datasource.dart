import 'dart:typed_data';

import '../../../platform_models/installed_apps_api.g.dart';

class PlatformAppLibraryDatasource() {
  final _api = InstalledAppsHostApi();

  Future<List<InstalledAppDto>> fetchInstalledApps() {
    return _api.getInstalledApps();
  }

  Future<Uint8List?> fetchAppIcon(String path, int sizePx) {
    return _api.getAppIcon(path, sizePx);
  }
}
