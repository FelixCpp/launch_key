import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../data_entities/shortcut_table.dart';

part 'summon_database.g.dart';

@DriftDatabase(
  tables: [
    ShortcutTable,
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

  int get schemaVersion => 1;
}
