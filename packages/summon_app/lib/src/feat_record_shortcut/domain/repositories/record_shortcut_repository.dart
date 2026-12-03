import '../../../domain_models/shortcut_key.dart';

abstract interface class RecordShortcutRepository {
  /// Namen der Summon-Kürzel, die [key] bereits belegen.
  Future<List<String>> findShortcutNamesWithKey(ShortcutKey key);

  Future<void> addShortcut({
    required String name,
    required String applicationName,
    required String applicationPath,
    required String applicationBundleId,
    required ShortcutKey key,
  });
}
