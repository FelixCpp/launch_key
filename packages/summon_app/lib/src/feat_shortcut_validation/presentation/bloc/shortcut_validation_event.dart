part of 'shortcut_validation_bloc.dart';

@freezed
sealed class ShortcutValidationEvent with _$ShortcutValidationEvent {
  const factory onSetup() = _OnSetup;
  const factory onValidate() = _OnValidate;
}
