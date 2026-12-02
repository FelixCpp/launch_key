// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'local_shortcut_sync_datasource.dart';

// ignore_for_file: type=lint
mixin _$LocalShortcutSyncDatasourceMixin on DatabaseAccessor<SummonDatabase> {
  $ApplicationTableTable get applicationTable =>
      attachedDatabase.applicationTable;
  $ShortcutTableTable get shortcutTable => attachedDatabase.shortcutTable;
  LocalShortcutSyncDatasourceManager get managers =>
      LocalShortcutSyncDatasourceManager(this);
}

class LocalShortcutSyncDatasourceManager {
  final _$LocalShortcutSyncDatasourceMixin _db;
  LocalShortcutSyncDatasourceManager(this._db);
  $$ApplicationTableTableTableManager get applicationTable =>
      $$ApplicationTableTableTableManager(
        _db.attachedDatabase,
        _db.applicationTable,
      );
  $$ShortcutTableTableTableManager get shortcutTable =>
      $$ShortcutTableTableTableManager(_db.attachedDatabase, _db.shortcutTable);
}
