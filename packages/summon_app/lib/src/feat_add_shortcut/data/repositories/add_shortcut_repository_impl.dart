import '../../../domain_models/shortcut_key.dart';
import '../../domain/repositories/add_shortcut_repository.dart';
import '../datasources/local_add_shortcut_datasource.dart';

final class const AddShortcutRepositoryImpl(
  final LocalAddShortcutDatasource localDatasource,
) implements AddShortcutRepository {
  @override
  Future<void> addShortcut({
    required String name,
    required String applicationPath,
    required ShortcutKey key,
  }) {
    return localDatasource.insertShortcut(
      .insert(
        name: name,
        applicationPath: applicationPath,
        isActive: true,
        shortcutLetter: key.letter,
        shortcutIsCmd: key.isCmd,
        shortcutIsShift: key.isShift,
        shortcutIsCtrl: key.isCtrl,
        shortcutIsOption: key.isOption,
      ),
    );
  }
}
