import '../../../domain_models/shortcut.dart';
import '../models/shortcut_conflict.dart';

abstract interface class ShortcutConflictsRepository {
  /// Sucht Konflikte für [shortcuts] und veröffentlicht das Ergebnis über
  /// [observeReport].
  Future<void> scan(List<Shortcut> shortcuts);

  Stream<ShortcutConflictReport> observeReport();

  Future<void> requestAccessibility();

  Future<void> close();
}
