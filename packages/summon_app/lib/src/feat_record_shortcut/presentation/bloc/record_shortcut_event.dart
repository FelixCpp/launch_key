part of 'record_shortcut_bloc.dart';

@freezed
sealed class RecordShortcutEvent with _$RecordShortcutEvent {
  const factory onRecordingStarted() = _OnRecordingStarted;
  const factory onRecordingStopped() = _OnRecordingStopped;
  const factory onNameChanged({
    required String name,
  }) = _OnNameChanged;
  const factory onKeyRecorded(
    ShortcutKey key,
  ) = _OnKeyRecorded;
  const factory onSave() = _OnSave;
  const factory onCancel() = _OnCancel;
}

@freezed
sealed class RecordShortcutUiEvent with _$RecordShortcutUiEvent {
  const factory onNavigateBack() = _OnNavigateBack;
}
