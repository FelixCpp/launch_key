// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'local_dashboard_datasource.dart';

// ignore_for_file: type=lint
mixin _$LocalDashboardDatasourceMixin on DatabaseAccessor<SummonDatabase> {
  $ApplicationTableTable get applicationTable =>
      attachedDatabase.applicationTable;
  $ShortcutTableTable get shortcutTable => attachedDatabase.shortcutTable;
  LocalDashboardDatasourceManager get managers =>
      LocalDashboardDatasourceManager(this);
}

class LocalDashboardDatasourceManager {
  final _$LocalDashboardDatasourceMixin _db;
  LocalDashboardDatasourceManager(this._db);
  $$ApplicationTableTableTableManager get applicationTable =>
      $$ApplicationTableTableTableManager(
        _db.attachedDatabase,
        _db.applicationTable,
      );
  $$ShortcutTableTableTableManager get shortcutTable =>
      $$ShortcutTableTableTableManager(_db.attachedDatabase, _db.shortcutTable);
}
