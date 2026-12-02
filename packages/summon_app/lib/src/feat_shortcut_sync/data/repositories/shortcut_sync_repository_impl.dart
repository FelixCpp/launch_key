import 'dart:async';

import '../../../data_entities/shortcut_with_application.dart';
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

  @override
  Future<void> startRecording() async {
    // Pausiert sind die Hotkeys abgemeldet; Änderungen merkt sich die Plattform
    // trotzdem und registriert sie beim Fortsetzen.
    await platformDatasource.setSuspended(true);
  }

  @override
  Future<void> stopRecording() async {
    final errors = await platformDatasource.setSuspended(false);
    _publish(errors.map((dto) => dto.toDomain()).toList());
  }

  @override
  Future<void> startSync() async {
    subscription = localDatasource
        .observeShortcuts()
        .asyncMap(_sync)
        .listen(_publish, onError: _errorsController.addError);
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

  Future<List<ShortcutSyncError>> _sync(
    List<ShortcutWithApplicationEntity> shortcuts,
  ) async {
    final dtos = shortcuts.map((entity) => entity.toDto()).toList();
    final errors = await platformDatasource.sync(dtos);
    return errors.map((dto) => dto.toDomain()).toList();
  }

  void _publish(List<ShortcutSyncError> errors) {
    _errors = .unmodifiable(errors);
    _errorsController.add(_errors);
  }
}

extension on ShortcutWithApplicationEntity {
  ShortcutDto toDto() {
    return .new(
      id: shortcut.id,
      applicationPath: application.path,
      letter: shortcut.shortcutLetter,
      isCmd: shortcut.shortcutIsCmd,
      isShift: shortcut.shortcutIsShift,
      isCtrl: shortcut.shortcutIsCtrl,
      isOption: shortcut.shortcutIsOption,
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
