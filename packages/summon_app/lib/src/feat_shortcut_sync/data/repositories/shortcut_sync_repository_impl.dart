import 'dart:async';

import '../../../data_database/summon_database.dart';
import '../../../domain_models/shortcut_sync_error.dart';
import '../../../platform_models/hotkeys_api.g.dart';
import '../../domain/repositories/shortcut_sync_repository.dart';
import '../datasources/local_shortcut_sync_datasource.dart';
import '../datasources/platform_shortcut_sync_datasource.dart';

final class ShortcutSyncRepositoryImpl(
  final LocalShortcutSyncDatasource localDatasource,
  final PlatformShortcutSyncDatasource platformDatasource,
) implements ShortcutSyncRepository {
  StreamSubscription? subscription;

  final _errorsController =
      StreamController<List<ShortcutSyncError>>.broadcast();
  List<ShortcutSyncError> _errors = const [];

  bool _isRecording = false;

  @override
  Future<void> startRecording() async {
    _isRecording = true;
    await platformDatasource.sync(const []);
  }

  @override
  Future<void> stopRecording() async {
    _isRecording = false;
    final shortcuts = await localDatasource.getShortcuts();
    _publish(await _sync(shortcuts));
  }

  @override
  Future<void> startSync() async {
    subscription = localDatasource
        .observeShortcuts()
        .asyncMap<List<ShortcutSyncError>?>(
          (shortcuts) => _isRecording ? null : _sync(shortcuts),
        )
        .listen(
          (errors) {
            if (errors != null) {
              _publish(errors);
            }
          },
          onError: _errorsController.addError,
        );
  }

  @override
  Stream<List<ShortcutSyncError>> observeSyncErrors() async* {
    yield _errors;
    yield* _errorsController.stream;
  }

  @override
  Future<void> close() async {
    await subscription?.cancel();
    await _errorsController.close();
  }

  Future<List<ShortcutSyncError>> _sync(List<ShortcutEntity> shortcuts) async {
    final dtos = shortcuts.map((entity) => entity.toDto()).toList();
    final errors = await platformDatasource.sync(dtos);
    return errors.map((dto) => dto.toDomain()).toList();
  }

  void _publish(List<ShortcutSyncError> errors) {
    _errors = .unmodifiable(errors);
    _errorsController.add(_errors);
  }
}

extension on ShortcutEntity {
  ShortcutDto toDto() {
    return .new(
      id: id,
      applicationPath: applicationPath,
      letter: shortcutLetter,
      isCmd: shortcutIsCmd,
      isShift: shortcutIsShift,
      isCtrl: shortcutIsCtrl,
      isOption: shortcutIsOption,
    );
  }
}

extension on ShortcutSyncErrorDto {
  ShortcutSyncError toDomain() {
    return switch (type) {
      .unknownKey => .unknownKey(shortcutId: shortcutId),
      .alreadyTaken => .alreadyTaken(shortcutId: shortcutId),
      .system => .system(shortcutId: shortcutId, osStatus: osStatus),
    };
  }
}
