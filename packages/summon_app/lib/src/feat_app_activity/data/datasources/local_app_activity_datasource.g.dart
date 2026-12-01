// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'local_app_activity_datasource.dart';

// ignore_for_file: type=lint
mixin _$LocalAppActivityDatasourceMixin on DatabaseAccessor<SummonDatabase> {
  $AppActivityTableTable get appActivityTable =>
      attachedDatabase.appActivityTable;
  LocalAppActivityDatasourceManager get managers =>
      LocalAppActivityDatasourceManager(this);
}

class LocalAppActivityDatasourceManager {
  final _$LocalAppActivityDatasourceMixin _db;
  LocalAppActivityDatasourceManager(this._db);
  $$AppActivityTableTableTableManager get appActivityTable =>
      $$AppActivityTableTableTableManager(
        _db.attachedDatabase,
        _db.appActivityTable,
      );
}
