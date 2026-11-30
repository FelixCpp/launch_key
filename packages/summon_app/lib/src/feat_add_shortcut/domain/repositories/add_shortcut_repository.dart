import '../../../domain_models/shortcut.dart';

abstract interface class AddShortcutRepository {
  Future<void> addShortcut(Shortcut shortcut);
}
