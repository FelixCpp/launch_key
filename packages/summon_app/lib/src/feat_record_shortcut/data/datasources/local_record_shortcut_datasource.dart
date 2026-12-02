import 'package:drift/drift.dart';

import '../../../data_database/summon_database.dart';
import '../../../data_entities/application_table.dart';
import '../../../data_entities/shortcut_table.dart';

part 'local_record_shortcut_datasource.g.dart';

@DriftAccessor(tables: [ShortcutTable, ApplicationTable])
class LocalRecordShortcutDatasource(super.attachedDatabase)
    extends DatabaseAccessor<SummonDatabase>
    with _$LocalRecordShortcutDatasourceMixin {
  Future<int> upsertApplication(ApplicationTableCompanion application) async {
    final entity = await into(applicationTable).insertReturning(
      application,
      onConflict: DoUpdate(
        (old) => ApplicationTableCompanion(
          name: application.name,
          path: application.path,
        ),
        target: [applicationTable.bundleId],
      ),
    );
    return entity.id;
  }

  Future<int> insertShortcut(ShortcutTableCompanion shortcut) {
    return into(shortcutTable).insert(shortcut);
  }

  Future<T> runInTransaction<T>(Future<T> Function() action) {
    return transaction(action);
  }
}
