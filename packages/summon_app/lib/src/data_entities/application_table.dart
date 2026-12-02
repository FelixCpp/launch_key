import 'package:drift/drift.dart';

@DataClassName('ApplicationEntity')
class ApplicationTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get path => text()();
  TextColumn get bundleId => text().unique()();
}
