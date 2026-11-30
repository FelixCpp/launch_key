import 'package:drift/drift.dart';

import '../../../data_database/summon_database.dart';
import '../../../data_entities/shortcut_table.dart';

part 'local_record_shortcut_datasource.g.dart';

@DriftAccessor(tables: [ShortcutTable])
class LocalRecordShortcutDatasource(super.attachedDatabase)
    extends DatabaseAccessor<SummonDatabase>
    with _$LocalRecordShortcutDatasourceMixin {
  Future<int> insertShortcut(ShortcutTableCompanion shortcut) {
    return into(shortcutTable).insert(shortcut);
  }
}
