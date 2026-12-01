part of 'menu_bar_bloc.dart';

@freezed
class const MenuBarState({
  required final bool isPanelVisible,
}) with _$MenuBarState {
  factory initial() {
    return const .new(isPanelVisible: false);
  }
}
