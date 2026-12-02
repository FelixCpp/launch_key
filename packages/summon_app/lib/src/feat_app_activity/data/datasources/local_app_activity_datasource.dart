import 'package:drift/drift.dart';

import '../../../data_database/summon_database.dart';
import '../../../data_entities/app_activity_table.dart';

part 'local_app_activity_datasource.g.dart';

@DriftAccessor(tables: [AppActivityTable])
final class LocalAppActivityDatasource(super.attachedDatabase)
    extends DatabaseAccessor<SummonDatabase>
    with _$LocalAppActivityDatasourceMixin {
  static const _rowId = 0;
  static const _defaultIsActive = true;

  Future<bool> isActive() async {
    final entity = await _query().getSingleOrNull();
    return entity?.isActive ?? _defaultIsActive;
  }

  Stream<bool> observeIsActive() {
    return _query().watchSingleOrNull().map((entity) {
      return entity?.isActive ?? _defaultIsActive;
    });
  }

  Future<void> setActive(bool isActive) {
    return into(appActivityTable).insertOnConflictUpdate(
      AppActivityTableCompanion.insert(id: .new(_rowId), isActive: isActive),
    );
  }

  SimpleSelectStatement<$AppActivityTableTable, AppActivityEntity> _query() {
    return select(appActivityTable)..where((table) => table.id.equals(_rowId));
  }
}
