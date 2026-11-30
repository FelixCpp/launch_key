part of 'app_library_bloc.dart';

@freezed
sealed class AppLibraryEvent with _$AppLibraryEvent {
  const factory onRefresh() = _OnRefresh;
  const factory onAppClicked(InstalledApp app) = _OnAppClicked;
  const factory onFilterChanged(String filter) = _OnFilterChanged;
  const factory onPickFromFiles() = _OnPickFromFiles;
  const factory onConfirm() = _OnConfirm;
}

@freezed
sealed class AppLibraryUiEvent with _$AppLibraryUiEvent {
  const factory onNavigateForward(InstalledApp app) = _OnNavigateForward;
}
