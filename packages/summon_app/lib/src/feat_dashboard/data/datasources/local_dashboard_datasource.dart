import 'package:drift/drift.dart';

import '../../../data_database/summon_database.dart';
import '../../../data_entities/shortcut_table.dart';

part 'local_dashboard_datasource.g.dart';

@DriftAccessor(tables: [ShortcutTable])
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

  Stream<List<ShortcutEntity>> observeShortcuts() {
    final query = select(shortcutTable);
    return query.watch();
  }
}
