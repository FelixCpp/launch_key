import '../../../domain_models/shortcut.dart';
import '../models/shortcut_conflict.dart';

abstract interface class ShortcutConflictsRepository {
  Future<void> scan(List<Shortcut> shortcuts);
  Stream<ShortcutConflictReport> observeReport();
  Future<void> requestAccessibility();
  Future<void> close();
}
