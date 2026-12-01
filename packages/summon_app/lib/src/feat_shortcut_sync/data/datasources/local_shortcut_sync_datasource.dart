import 'package:drift/drift.dart';

import '../../../data_database/summon_database.dart';
import '../../../data_entities/shortcut_table.dart';

part 'local_shortcut_sync_datasource.g.dart';

@DriftAccessor(tables: [ShortcutTable])
final class LocalShortcutSyncDatasource(super.attachedDatabase)
    extends DatabaseAccessor<SummonDatabase>
    with _$LocalShortcutSyncDatasourceMixin {
  Stream<List<ShortcutEntity>> observeShortcuts() {
    final query = shortcutTable.select()..where((it) => it.isActive);
    return query.watch();
  }
}
