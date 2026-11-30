part of 'add_shortcut_bloc.dart';

@freezed
sealed class AddShortcutEvent with _$AddShortcutEvent {
  const factory onSetup() = _OnSetup;

  const factory onNameChanged({
    required String name,
  }) = _OnNameChanged;

  const factory onApplicationPathChanged({
    required String applicationPath,
  }) = _OnApplicationPathChanged;

  const factory onKeyRecorded({
    required ShortcutKey key,
  }) = _OnKeyRecorded;

  const factory onSave() = _OnSave;
}
