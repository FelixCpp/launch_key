part of 'app_library_bloc.dart';

@freezed
class const AppLibraryState({
  required final List<InstalledApp> installedApps,
}) with _$AppLibraryState {
  factory initial() {
    return const .new(installedApps: []);
  }
}
