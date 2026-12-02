import 'package:drift/drift.dart';

import '../data_database/summon_database.dart';

typedef ShortcutWithApplicationEntity = ({
  ShortcutEntity shortcut,
  ApplicationEntity application,
});

extension SelectShortcutsWithApplication on SummonDatabase {
  JoinedSelectStatement<HasResultSet, dynamic> selectShortcutsWithApplication() {
    return select(shortcutTable).join([
      innerJoin(
        applicationTable,
        applicationTable.id.equalsExp(shortcutTable.applicationId),
      ),
    ]);
  }
}

extension ReadShortcutWithApplication on TypedResult {
  ShortcutWithApplicationEntity readShortcutWithApplication(
    SummonDatabase database,
  ) {
    return (
      shortcut: readTable(database.shortcutTable),
      application: readTable(database.applicationTable),
    );
  }
}
