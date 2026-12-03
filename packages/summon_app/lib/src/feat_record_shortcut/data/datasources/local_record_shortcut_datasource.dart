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

  /// Namen aller Summon-Kürzel (auch inaktiver) mit genau dieser Tastenkombination.
  Future<List<String>> findShortcutNamesWithKey({
    required String letter,
    required bool isCmd,
    required bool isShift,
    required bool isCtrl,
    required bool isOption,
  }) {
    final query = selectOnly(shortcutTable)
      ..addColumns([shortcutTable.name])
      ..where(
        shortcutTable.shortcutLetter.lower().equals(letter.toLowerCase()) &
            shortcutTable.shortcutIsCmd.equals(isCmd) &
            shortcutTable.shortcutIsShift.equals(isShift) &
            shortcutTable.shortcutIsCtrl.equals(isCtrl) &
            shortcutTable.shortcutIsOption.equals(isOption),
      );

    return query.map((row) => row.read(shortcutTable.name)!).get();
  }

  Future<int> insertShortcut(ShortcutTableCompanion shortcut) {
    return into(shortcutTable).insert(shortcut);
  }

  Future<T> runInTransaction<T>(Future<T> Function() action) {
    return transaction(action);
  }
}
