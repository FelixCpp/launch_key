import '../../../domain_models/shortcut.dart';

abstract interface class DashboardRepository {
  Stream<List<Shortcut>> observeShortcuts();
}
