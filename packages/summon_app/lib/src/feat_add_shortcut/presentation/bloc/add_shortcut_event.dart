part of 'add_shortcut_bloc.dart';

@freezed
sealed class AddShortcutEvent with _$AddShortcutEvent {
  const factory onSetup() = _OnSetup;
  const factory onNameChanged({
    required String name,
  }) = _OnNameChanged;
  const factory onApplicationPathChanged(
    String applicationPath,
  ) = _OnApplicationPathChanged;
  const factory onKeyRecorded(
    ShortcutKey key,
  ) = _OnKeyRecorded;
  const factory onSave() = _OnSave;
}

@freezed
sealed class AddShortcutUiEvent with _$AddShortcutUiEvent {
  const factory onNavigateBack() = _OnNavigateBack;
}
