part of 'app_library_bloc.dart';

@freezed
sealed class AppLibraryEvent with _$AppLibraryEvent {
  const factory onRefresh() = _OnRefresh;
}
