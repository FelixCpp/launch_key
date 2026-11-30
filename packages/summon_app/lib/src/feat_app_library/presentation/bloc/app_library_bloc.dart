import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/models/installed_app.dart';
import '../../domain/repositories/app_library_repository.dart';

part 'app_library_bloc.freezed.dart';
part 'app_library_event.dart';
part 'app_library_state.dart';

class AppLibraryBloc(final AppLibraryRepository repository)
    extends Bloc<AppLibraryEvent, AppLibraryState> {
  this : super(.initial()) {
    on<_OnRefresh>((event, emit) async {
      final installedApps = await repository.fetchInstalledApps();
      emit(state.copyWith(installedApps: installedApps));
    }, transformer: droppable());

    on<_OnAppClicked>((event, emit) {
      emit(state.copyWith(selectedAppPath: event.app.path));
    }, transformer: restartable());

    on<_OnFilterChanged>((event, emit) {
      emit(state.copyWith(filterText: event.filter));
    }, transformer: sequential());

    on<_OnPickFromFiles>((event, emit) {
      // TODO
    }, transformer: droppable());
  }
}
