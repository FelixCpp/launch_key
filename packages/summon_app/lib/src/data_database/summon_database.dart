import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../data_entities/app_activity_table.dart';
import '../data_entities/application_table.dart';
import '../data_entities/shortcut_table.dart';

part 'summon_database.g.dart';

@DriftDatabase(
  tables: [
    ShortcutTable,
    AppActivityTable,
    ApplicationTable,
  ],
)
final class SummonDatabase(super.e) extends _$SummonDatabase {
  factory open() {
    return .new(driftDatabase(name: 'summon'));
  }

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      beforeOpen: (details) async {
        await customStatement('PRAGMA foreign_keys = ON');
      },
    );
  }
}
