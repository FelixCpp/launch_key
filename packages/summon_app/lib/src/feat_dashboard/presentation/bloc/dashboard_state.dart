part of 'dashboard_bloc.dart';

@freezed
class const DashboardState({
  required final List<Shortcut> shortcuts,
  required final List<Shortcut> filteredShortcuts,
  required final String filterText,
  required final bool isAppActive,
}) with _$DashboardState {
  factory initial() {
    return const .new(
      shortcuts: [],
      filteredShortcuts: [],
      filterText: '',
      isAppActive: true,
    );
  }
}
