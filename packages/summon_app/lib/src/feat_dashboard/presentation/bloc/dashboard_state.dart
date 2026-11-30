part of 'dashboard_bloc.dart';

@freezed
class const DashboardState({
  required final List<Shortcut> shortcuts,
}) with _$DashboardState {
  factory initial() {
    return const .new(shortcuts: []);
  }
}
