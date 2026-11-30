import '../../../data_database/summon_database.dart';
import '../../../domain_models/shortcut.dart';
import '../../domain/repositories/add_shortcut_repository.dart';
import '../datasources/local_add_shortcut_datasource.dart';

final class const AddShortcutRepositoryImpl(
  final LocalAddShortcutDatasource localDatasource,
) implements AddShortcutRepository {
  @override
  Future<void> addShortcut(Shortcut shortcut) async {
    await localDatasource.insertShortcut(shortcut.toCompanion());
  }
}

extension on Shortcut {
  ShortcutTableCompanion toCompanion() {
    return .insert(
      name: name,
      applicationPath: applicationPath,
      isActive: isActive,
      shortcutLetter: key.letter,
      shortcutIsCmd: key.isCmd,
      shortcutIsShift: key.isShift,
      shortcutIsCtrl: key.isCtrl,
      shortcutIsOption: key.isOption,
    );
  }
}
