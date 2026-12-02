// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'local_record_shortcut_datasource.dart';

// ignore_for_file: type=lint
mixin _$LocalRecordShortcutDatasourceMixin on DatabaseAccessor<SummonDatabase> {
  $ApplicationTableTable get applicationTable =>
      attachedDatabase.applicationTable;
  $ShortcutTableTable get shortcutTable => attachedDatabase.shortcutTable;
  LocalRecordShortcutDatasourceManager get managers =>
      LocalRecordShortcutDatasourceManager(this);
}

class LocalRecordShortcutDatasourceManager {
  final _$LocalRecordShortcutDatasourceMixin _db;
  LocalRecordShortcutDatasourceManager(this._db);
  $$ApplicationTableTableTableManager get applicationTable =>
      $$ApplicationTableTableTableManager(
        _db.attachedDatabase,
        _db.applicationTable,
      );
  $$ShortcutTableTableTableManager get shortcutTable =>
      $$ShortcutTableTableTableManager(_db.attachedDatabase, _db.shortcutTable);
}
