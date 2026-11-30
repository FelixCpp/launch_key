part of 'app_library_bloc.dart';

@freezed
class const AppLibraryState({
  /// Alle installierten Apps, ungefiltert.
  required final List<InstalledApp> installedApps,

  /// [installedApps] gefiltert nach [filterText], fertig zur Anzeige.
  required final List<InstalledApp> filteredApps,
  required final String filterText,
  required final InstalledApp? selectedApp,
}) with _$AppLibraryState {
  factory initial() {
    return const .new(
      installedApps: [],
      filteredApps: [],
      filterText: '',
      selectedApp: null,
    );
  }
}
