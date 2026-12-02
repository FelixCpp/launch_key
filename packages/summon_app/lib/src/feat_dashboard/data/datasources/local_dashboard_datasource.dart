import 'package:drift/drift.dart';

import '../../../data_database/summon_database.dart';
import '../../../data_entities/application_table.dart';
import '../../../data_entities/shortcut_table.dart';
import '../../../data_entities/shortcut_with_application.dart';

part 'local_dashboard_datasource.g.dart';

@DriftAccessor(tables: [ShortcutTable, ApplicationTable])
class LocalDashboardDatasource(super.attachedDatabase)
    extends DatabaseAccessor<SummonDatabase>
    with _$LocalDashboardDatasourceMixin {
  Future<void> remove(int shortcutId) {
    final query = delete(shortcutTable)
      ..where((table) => table.id.equals(shortcutId));

    return query.go();
  }

  Future<void> toggle(int shortcutId, bool newValue) {
    final query = update(shortcutTable)
      ..where((table) => table.id.equals(shortcutId));

    return query.write(
      ShortcutTableCompanion(
        isActive: .new(newValue),
      ),
    );
  }

  Stream<List<ShortcutWithApplicationEntity>> observeShortcuts() {
    final query = attachedDatabase.selectShortcutsWithApplication();
    return query.watch().map((rows) {
      return rows
          .map((row) => row.readShortcutWithApplication(attachedDatabase))
          .toList();
    });
  }
}
