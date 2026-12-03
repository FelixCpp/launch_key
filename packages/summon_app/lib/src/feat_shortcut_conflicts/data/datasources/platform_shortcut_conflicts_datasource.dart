import '../../../platform_models/shortcut_conflicts_api.g.dart';

class PlatformShortcutConflictsDatasource() {
  final _api = ShortcutConflictsHostApi();

  Future<bool> isAccessibilityTrusted() {
    return _api.isAccessibilityTrusted();
  }

  Future<void> requestAccessibility() {
    return _api.requestAccessibility();
  }

  Future<List<ShortcutConflictDto>> scan(List<ConflictQueryDto> shortcuts) {
    return _api.scan(shortcuts);
  }
}
