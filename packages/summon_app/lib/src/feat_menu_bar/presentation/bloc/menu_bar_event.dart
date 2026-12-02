part of 'menu_bar_bloc.dart';

@freezed
sealed class MenuBarEvent with _$MenuBarEvent {
  const factory onSetup() = _OnSetup;
}

@freezed
sealed class MenuBarUiEvent with _$MenuBarUiEvent {
  const factory onPanelVisible() = _OnPanelVisible;
  const factory onPanelHidden() = _OnPanelHidden;
}
