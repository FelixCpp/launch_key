import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:use_in_case/use_in_case.dart';

import '../../../domain_models/shortcut_key.dart';
import '../../../feat_shortcut_sync/domain/repositories/shortcut_sync_repository.dart';
import '../../domain/repositories/add_shortcut_repository.dart';
import '../../domain/usecases/add_shortcut_interactor.dart';

part 'add_shortcut_bloc.freezed.dart';
part 'add_shortcut_state.dart';
part 'add_shortcut_event.dart';

class AddShortcutBloc(
  final AddShortcutRepository repository,
  final ShortcutSyncRepository syncRepository, {
  required final String applicationName,
  required final String applicationPath,
}) extends Bloc<AddShortcutEvent, AddShortcutState>
    with BlocPresentationMixin<AddShortcutState, AddShortcutUiEvent> {
  final addShortcut = AddShortcutInteractor(repository);

  this
    : super(
        .initial(name: applicationName, applicationPath: applicationPath),
      ) {
    on<_OnSetup>((event, emit) {
      return syncRepository.startRecording();
    });
    on<_OnNameChanged>((event, emit) {
      emit(state.copyWith(name: event.name));
    });
    on<_OnKeyRecorded>((event, emit) {
      emit(state.copyWith(key: event.key));
    });
    on<_OnSave>((event, emit) async {
      final key = state.key;
      if (!state.canSave || key == null) {
        return;
      }

      await addShortcut
          .busyStateChange((isBusy) => emit(state.copyWith(isSaving: isBusy)))
          .after((_) {
            emitPresentation(const .onNavigateBack());
          })
          .run((
            name: state.name.trim(),
            applicationPath: state.applicationPath.trim(),
            key: key,
          ));
    });
  }

  @override
  Future<void> close() async {
    await syncRepository.stopRecording();
    return super.close();
  }
}
