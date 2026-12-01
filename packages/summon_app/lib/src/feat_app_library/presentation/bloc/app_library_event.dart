part of 'app_library_bloc.dart';

@freezed
sealed class AppLibraryEvent with _$AppLibraryEvent {
  const factory onRefresh() = _OnRefresh;
  const factory onAppClicked(InstalledApp app) = _OnAppClicked;
  const factory onFilterChanged(String filter) = _OnFilterChanged;
  /// Enter im Suchfeld: öffnet den ersten Treffer.
  const factory onFilterSubmitted() = _OnFilterSubmitted;
  const factory onPickFromFiles() = _OnPickFromFiles;
}

@freezed
sealed class AppLibraryUiEvent with _$AppLibraryUiEvent {
  const factory onNavigateForward(InstalledApp app) = _OnNavigateForward;
}
