import 'dart:typed_data';

import '../../../platform_models/app_icons_api.g.dart';

class PlatformAppIconDatasource() {
  final _api = AppIconsHostApi();

  Future<Uint8List?> fetchAppIcon(String path, int sizePx) {
    return _api.getAppIcon(path, sizePx);
  }
}
