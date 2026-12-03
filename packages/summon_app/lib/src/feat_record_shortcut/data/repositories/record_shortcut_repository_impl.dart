import '../../../domain_models/shortcut_key.dart';
import '../../domain/repositories/record_shortcut_repository.dart';
import '../datasources/local_record_shortcut_datasource.dart';

final class const RecordShortcutRepositoryImpl(
  final LocalRecordShortcutDatasource localDatasource,
) implements RecordShortcutRepository {
  @override
  Future<List<String>> findShortcutNamesWithKey(ShortcutKey key) {
    return localDatasource.findShortcutNamesWithKey(
      letter: key.letter,
      isCmd: key.isCmd,
      isShift: key.isShift,
      isCtrl: key.isCtrl,
      isOption: key.isOption,
    );
  }

  @override
  Future<void> addShortcut({
    required String name,
    required String applicationName,
    required String applicationPath,
    required String applicationBundleId,
    required ShortcutKey key,
  }) {
    return localDatasource.runInTransaction(() async {
      final applicationId = await localDatasource.upsertApplication(
        .insert(
          name: applicationName,
          path: applicationPath,
          bundleId: applicationBundleId,
        ),
      );

      await localDatasource.insertShortcut(
        .insert(
          name: name,
          isActive: true,
          shortcutLetter: key.letter,
          shortcutIsCmd: key.isCmd,
          shortcutIsShift: key.isShift,
          shortcutIsCtrl: key.isCtrl,
          shortcutIsOption: key.isOption,
          applicationId: applicationId,
        ),
      );
    });
  }
}
