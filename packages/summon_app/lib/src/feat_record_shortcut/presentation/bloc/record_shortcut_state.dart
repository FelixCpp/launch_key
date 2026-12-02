part of 'record_shortcut_bloc.dart';

@freezed
class const RecordShortcutState({
  required final String name,
  required final String applicationPath,
  required final ShortcutKey? key,
  required final bool isSaving,
}) with _$RecordShortcutState {
  factory initial({
    required String name,
    required String applicationPath,
  }) {
    return .new(
      name: name,
      applicationPath: applicationPath,
      key: null,
      isSaving: false,
    );
  }

  bool get canSave {
    return name.trim().isNotEmpty &&
        applicationPath.trim().isNotEmpty &&
        key?.hasModifier == true &&
        !isSaving;
  }
}
