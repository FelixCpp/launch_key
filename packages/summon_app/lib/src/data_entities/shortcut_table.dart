import 'package:drift/drift.dart';

@DataClassName('ShortcutEntity')
class ShortcutTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get applicationPath => text()();
  BoolColumn get isActive => boolean()();
  TextColumn get shortcutLetter => text()();
  BoolColumn get shortcutIsCmd => boolean()();
  BoolColumn get shortcutIsShift => boolean()();
  BoolColumn get shortcutIsCtrl => boolean()();
  BoolColumn get shortcutIsOption => boolean()();
}
