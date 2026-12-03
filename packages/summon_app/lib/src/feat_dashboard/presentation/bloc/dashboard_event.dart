part of 'dashboard_bloc.dart';

@freezed
sealed class DashboardEvent with _$DashboardEvent {
  const factory onSetup() = _OnSetup;
  const factory onToggle() = _OnToggle;
  const factory onRemove(Shortcut shortcut) = _OnRemove;
  const factory onAddShortcut() = _OnAddShortcut;
  const factory onFilterChanged(String filter) = _OnFilterChanged;
  const factory onDismissRelocation(Shortcut shortcut) = _OnDismissRelocation;
  const factory onScanConflicts() = _OnScanConflicts;
  const factory onRequestAccessibility() = _OnRequestAccessibility;
}

@freezed
sealed class DashboardUiEvent with _$DashboardUiEvent {
  const factory onNavigateToAppLibrary() = _OnNavigateToAppLibrary;
}
