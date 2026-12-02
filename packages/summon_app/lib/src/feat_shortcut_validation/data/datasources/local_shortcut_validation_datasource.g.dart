// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'local_shortcut_validation_datasource.dart';

// ignore_for_file: type=lint
mixin _$LocalShortcutValidationDatasourceMixin
    on DatabaseAccessor<SummonDatabase> {
  $ApplicationTableTable get applicationTable =>
      attachedDatabase.applicationTable;
  $ShortcutTableTable get shortcutTable => attachedDatabase.shortcutTable;
  LocalShortcutValidationDatasourceManager get managers =>
      LocalShortcutValidationDatasourceManager(this);
}

class LocalShortcutValidationDatasourceManager {
  final _$LocalShortcutValidationDatasourceMixin _db;
  LocalShortcutValidationDatasourceManager(this._db);
  $$ApplicationTableTableTableManager get applicationTable =>
      $$ApplicationTableTableTableManager(
        _db.attachedDatabase,
        _db.applicationTable,
      );
  $$ShortcutTableTableTableManager get shortcutTable =>
      $$ShortcutTableTableTableManager(_db.attachedDatabase, _db.shortcutTable);
}
