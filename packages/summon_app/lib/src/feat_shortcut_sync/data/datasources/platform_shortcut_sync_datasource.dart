import '../../../platform_models/hotkeys_api.g.dart';

class PlatformShortcutSyncDatasource {
  final _api = HotKeysHostApi();

  Future<List<ShortcutSyncErrorDto>> sync(List<ShortcutDto> shortcuts) {
    return _api.sync(shortcuts);
  }

  Future<List<ShortcutSyncErrorDto>> setSuspended(bool suspended) {
    return _api.setSuspended(suspended);
  }
}
