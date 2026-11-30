import '../../../domain_models/shortcut.dart';

abstract interface class DashboardRepository {
  Future<void> remove(Shortcut shortcut);
  Future<void> toggle(Shortcut shortcut);
  Stream<List<Shortcut>> observeShortcuts();
}
