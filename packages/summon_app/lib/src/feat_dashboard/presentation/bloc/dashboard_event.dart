part of 'dashboard_bloc.dart';

@freezed
sealed class DashboardEvent with _$DashboardEvent {
  const factory onSetup() = _OnSetup;
  const factory onToggle(Shortcut shortcut) = _OnToggle;
  const factory onRemove(Shortcut shortcut) = _OnRemove;
  const factory onClose() = _OnClose;
}
