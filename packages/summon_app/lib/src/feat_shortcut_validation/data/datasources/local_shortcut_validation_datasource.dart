import 'package:drift/drift.dart';

import '../../../data_database/summon_database.dart';
import '../../../data_entities/application_table.dart';
import '../../../data_entities/shortcut_table.dart';

part 'local_shortcut_validation_datasource.g.dart';

@DriftAccessor(tables: [ShortcutTable, ApplicationTable])
class LocalShortcutValidationDatasource(super.attachedDatabase)
    extends DatabaseAccessor<SummonDatabase>
    with _$LocalShortcutValidationDatasourceMixin {
  Future<List<ApplicationEntity>> getApplicationsInUse() {
    final query = select(applicationTable)
      ..where((application) {
        return existsQuery(
          select(shortcutTable)..where((shortcut) {
            return shortcut.applicationId.equalsExp(application.id);
          }),
        );
      });

    return query.get();
  }

  Future<void> updateApplicationPath(int applicationId, String newPath) {
    final query = update(applicationTable)
      ..where((application) => application.id.equals(applicationId));

    return query.write(ApplicationTableCompanion(path: .new(newPath)));
  }
}
