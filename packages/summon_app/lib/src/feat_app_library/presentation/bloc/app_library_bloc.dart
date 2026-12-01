import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:use_in_case/use_in_case.dart';

import '../../domain/models/installed_app.dart';
import '../../domain/repositories/app_library_repository.dart';
import '../../domain/usecases/pick_app_from_disk_interactor.dart';

part 'app_library_bloc.freezed.dart';
part 'app_library_event.dart';
part 'app_library_state.dart';

class AppLibraryBloc(final AppLibraryRepository repository)
    extends Bloc<AppLibraryEvent, AppLibraryState>
    with BlocPresentationMixin<AppLibraryState, AppLibraryUiEvent> {
  final pickAppFromDisk = PickAppFromDiskInteractor(repository);

  this : super(.initial()) {
    on<_OnRefresh>((event, emit) async {
      final installedApps = await repository.fetchInstalledApps();

      emit(
        _applyFilter(
          state.copyWith(
            installedApps: installedApps,
          ),
        ),
      );
    }, transformer: droppable());

    on<_OnAppClicked>((event, emit) {
      emitPresentation(.onNavigateForward(event.app));
    }, transformer: droppable());

    on<_OnFilterChanged>((event, emit) {
      emit(
        _applyFilter(
          state.copyWith(
            filterText: event.filter,
          ),
        ),
      );
    }, transformer: sequential());

    on<_OnFilterSubmitted>((event, emit) {
      if (state.filteredApps.firstOrNull case final app?) {
        emitPresentation(.onNavigateForward(app));
      }
    }, transformer: droppable());

    on<_OnPickFromFiles>((event, emit) {
      return pickAppFromDisk.after((app) {
        if (app != null) {
          emitPresentation(.onNavigateForward(app));
        }
      }).run();
    }, transformer: droppable());
  }

  static AppLibraryState _applyFilter(AppLibraryState state) {
    return state.copyWith(
      filteredApps: state.installedApps.matching(
        state.filterText,
      ),
    );
  }
}
