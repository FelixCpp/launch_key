import '../../../data_database/summon_database.dart';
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
  Future<void> toggle(Shortcut shortcut) {
    return localDatasource.toggle(shortcut.id, !shortcut.isActive);
  }

  @override
  Stream<List<Shortcut>> observeShortcuts() {
    return localDatasource.observeShortcuts().map((shortcuts) {
      return shortcuts.map((entity) => entity.toDomain()).toList();
    });
  }
}

extension on ShortcutEntity {
  Shortcut toDomain() {
    return .new(
      id: id,
      name: name,
      applicationPath: applicationPath,
      isActive: isActive,
      key: .new(
        letter: shortcutLetter,
        isCmd: shortcutIsCmd,
        isShift: shortcutIsShift,
        isCtrl: shortcutIsCtrl,
        isOption: shortcutIsOption,
      ),
    );
  }
}
