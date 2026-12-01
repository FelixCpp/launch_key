import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../data_entities/app_activity_table.dart';
import '../data_entities/shortcut_table.dart';

part 'summon_database.g.dart';

@DriftDatabase(
  tables: [
    ShortcutTable,
    AppActivityTable,
  ],
)
final class SummonDatabase(super.e) extends _$SummonDatabase {
  factory open() {
    return .new(
      driftDatabase(
        name: 'summon',
      ),
    );
  }

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onUpgrade: (migrator, from, to) async {
        if (from < 2) {
          await migrator.createTable(appActivityTable);
        }
      },
    );
  }
}
