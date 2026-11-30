import '../../../domain_models/shortcut_sync_error.dart';

abstract interface class ShortcutSyncRepository {
  Future<void> startRecording();
  Future<void> stopRecording();
  Future<void> startSync();

  Stream<List<ShortcutSyncError>> observeSyncErrors();

  Future<void> close();
}
