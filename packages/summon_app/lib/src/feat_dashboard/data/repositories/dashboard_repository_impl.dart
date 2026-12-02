import '../../../data_conversions/shortcut_entity.dart';
import '../../../domain_models/shortcut.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../datasources/local_dashboard_datasource.dart';

final class const DashboardRepositoryImpl(
  final LocalDashboardDatasource localDatasource,
) implements DashboardRepository {
  @override
  Future<void> remove(Shortcut shortcut) {
    return localDatasource.remove(shortcut.id);
  }

  @override
  Stream<List<Shortcut>> observeShortcuts() {
    return localDatasource.observeShortcuts().map((shortcuts) {
      return shortcuts.map((entity) => entity.toDomain()).toList();
    });
  }
}
