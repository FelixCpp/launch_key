import 'package:drift/drift.dart';

import '../../../data_database/summon_database.dart';
import '../../../data_entities/shortcut_table.dart';

part 'local_dashboard_datasource.g.dart';

@DriftAccessor(tables: [ShortcutTable])
class LocalDashboardDatasource(super.attachedDatabase)
    extends DatabaseAccessor<SummonDatabase>
    with _$LocalDashboardDatasourceMixin {
  Stream<List<ShortcutEntity>> observeShortcuts() {
    final query = select(shortcutTable);
    return query.watch();
  }
}
