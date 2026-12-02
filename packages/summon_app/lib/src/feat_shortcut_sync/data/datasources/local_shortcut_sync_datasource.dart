import 'package:drift/drift.dart';

import '../../../data_database/summon_database.dart';
import '../../../data_entities/application_table.dart';
import '../../../data_entities/shortcut_table.dart';
import '../../../data_entities/shortcut_with_application.dart';

part 'local_shortcut_sync_datasource.g.dart';

@DriftAccessor(tables: [ShortcutTable, ApplicationTable])
final class LocalShortcutSyncDatasource(super.attachedDatabase)
    extends DatabaseAccessor<SummonDatabase>
    with _$LocalShortcutSyncDatasourceMixin {
  Stream<List<ShortcutWithApplicationEntity>> observeShortcuts() {
    final query = attachedDatabase.selectShortcutsWithApplication()
      ..where(shortcutTable.isActive);
    return query.watch().map((rows) {
      return rows
          .map((row) => row.readShortcutWithApplication(attachedDatabase))
          .toList();
    });
  }
}
