part of 'add_shortcut_bloc.dart';

enum AddShortcutStatus { editing, saving, saved }

@freezed
class const AddShortcutState({
  required final String name,
  required final String applicationPath,
  required final ShortcutKey? key,
  required final AddShortcutStatus status,
}) with _$AddShortcutState {
  factory initial() {
    return const .new(
      name: '',
      applicationPath: '',
      key: null,
      status: .editing,
    );
  }

  bool get canSave {
    return name.trim().isNotEmpty &&
        applicationPath.trim().isNotEmpty &&
        key != null &&
        status == .editing;
  }
}
