import '../../../domain_models/shortcut_key.dart';

abstract interface class RecordShortcutRepository {
  Future<void> addShortcut({
    required String name,
    required String applicationPath,
    required ShortcutKey key,
  });
}
