part of 'add_shortcut_bloc.dart';

@freezed
class const AddShortcutState({
  required final String name,
  required final String applicationPath,
  required final ShortcutKey? key,
  required final bool isSaving,
}) with _$AddShortcutState {
  factory initial() {
    return const .new(
      name: '',
      applicationPath: '',
      key: null,
      isSaving: false,
    );
  }

  bool get canSave {
    return name.trim().isNotEmpty &&
        applicationPath.trim().isNotEmpty &&
        key != null &&
        !isSaving;
  }
}
