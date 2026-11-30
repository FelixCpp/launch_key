part of 'record_shortcut_bloc.dart';

@freezed
sealed class RecordShortcutEvent with _$RecordShortcutEvent {
  const factory onSetup() = _OnSetup;
  const factory onNameChanged({
    required String name,
  }) = _OnNameChanged;
  const factory onKeyRecorded(
    ShortcutKey key,
  ) = _OnKeyRecorded;
  const factory onSave() = _OnSave;
}

@freezed
sealed class RecordShortcutUiEvent with _$RecordShortcutUiEvent {
  const factory onNavigateBack() = _OnNavigateBack;
}
