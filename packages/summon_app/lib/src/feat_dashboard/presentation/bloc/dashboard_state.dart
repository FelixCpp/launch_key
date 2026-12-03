part of 'dashboard_bloc.dart';

@freezed
class const DashboardState({
  required final List<Shortcut> shortcuts,
  required final List<Shortcut> filteredShortcuts,
  required final ShortcutDuplicateMap duplicates,
  required final String filterText,
  required final bool isAppActive,
  required final ApplicationStatusMap applicationStatus,
  required final ShortcutConflictReport conflicts,
}) with _$DashboardState {
  factory initial() {
    return .new(
      shortcuts: [],
      filteredShortcuts: [],
      duplicates: ShortcutDuplicateMap({}),
      filterText: '',
      isAppActive: true,
      applicationStatus: ApplicationStatusMap({}),
      conflicts: .initial(),
    );
  }
}
