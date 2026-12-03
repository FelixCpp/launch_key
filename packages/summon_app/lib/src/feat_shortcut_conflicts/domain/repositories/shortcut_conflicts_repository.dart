import '../../../domain_models/shortcut.dart';
import '../../../domain_models/shortcut_key.dart';
import '../models/shortcut_conflict.dart';

abstract interface class ShortcutConflictsRepository {
  Future<void> scan(List<Shortcut> shortcuts);
  Stream<ShortcutConflictReport> observeReport();

  /// Prüft eine einzelne Tastenkombination, ohne den Report zu verändern.
  Future<ShortcutKeyConflicts> check(ShortcutKey key);
  Future<void> requestAccessibility();
  Future<void> close();
}
