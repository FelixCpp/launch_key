import 'package:drift/drift.dart';

@DataClassName('AppActivityEntity')
class AppActivityTable extends Table {
  IntColumn get id => integer()();
  BoolColumn get isActive => boolean()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
