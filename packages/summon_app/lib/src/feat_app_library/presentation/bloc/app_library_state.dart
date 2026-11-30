part of 'app_library_bloc.dart';

@freezed
class const AppLibraryState({
  required final List<InstalledApp> installedApps,
  required final String filterText,
  required final String? selectedAppPath,
}) with _$AppLibraryState {
  factory initial() {
    return const .new(
      installedApps: [],
      filterText: '',
      selectedAppPath: null,
    );
  }
}
