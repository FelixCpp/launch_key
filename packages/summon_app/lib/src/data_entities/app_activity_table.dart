import 'package:drift/drift.dart';

/// Einzeilige Tabelle mit dem globalen Aktiv-/Stumm-Zustand von Summon.
@DataClassName('AppActivityEntity')
class AppActivityTable extends Table {
  IntColumn get id => integer()();
  BoolColumn get isActive => boolean()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
