import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:use_in_case/use_in_case.dart';

import '../../../domain_models/shortcut_key.dart';
import '../../../feat_shortcut_conflicts/domain/models/shortcut_conflict.dart';
import '../../../feat_shortcut_conflicts/domain/repositories/shortcut_conflicts_repository.dart';
import '../../../feat_shortcut_sync/domain/repositories/shortcut_sync_repository.dart';
import '../../domain/repositories/record_shortcut_repository.dart';
import '../../domain/usecases/add_shortcut_interactor.dart';

part 'record_shortcut_bloc.freezed.dart';
part 'record_shortcut_state.dart';
part 'record_shortcut_event.dart';

class RecordShortcutBloc(
  final RecordShortcutRepository repository,
  final ShortcutSyncRepository syncRepository,
  final ShortcutConflictsRepository conflictsRepository, {
  required final String applicationName,
  required final String applicationPath,
  required final String applicationBundleId,
}) extends Bloc<RecordShortcutEvent, RecordShortcutState>
    with BlocPresentationMixin<RecordShortcutState, RecordShortcutUiEvent> {
  final addShortcut = AddShortcutInteractor(repository);
  var _isRecording = false;

  this
    : super(
        .initial(
          name: applicationName,
          applicationPath: applicationPath,
        ),
      ) {
    on<_OnRecordingStarted>((event, emit) async {
      if (_isRecording) {
        return;
      }
      _isRecording = true;
      await syncRepository.startRecording();
    });
    on<_OnRecordingStopped>((event, emit) async {
      if (!_isRecording) {
        return;
      }
      _isRecording = false;
      await syncRepository.stopRecording();
    });
    on<_OnNameChanged>((event, emit) {
      emit(state.copyWith(name: event.name));
    });
    on<_OnKeyRecorded>((event, emit) async {
      final key = event.key;
      // Alte Ergebnisse stehen lassen, bis die neuen da sind: sonst blinken
      // die Hinweise bei jeder Aufnahme kurz weg, auch wenn sich nichts ändert.
      emit(
        state.copyWith(
          key: key,
          foreignConflicts: .checking(
            previous: state.foreignConflicts?.latestResult,
          ),
        ),
      );

      final duplicates = await repository.findShortcutNamesWithKey(key);
      emit(
        state.copyWith(
          duplicateNames: duplicates,
          duplicatesCheckedFor: key,
        ),
      );

      try {
        final result = await conflictsRepository.check(key);
        emit(state.copyWith(foreignConflicts: .done(result)));
      } on Exception {
        emit(state.copyWith(foreignConflicts: const .failed()));
      }
    }, transformer: restartable());
    on<_OnCancel>((event, emit) {
      emitPresentation(const .onNavigateBack());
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
            applicationName: applicationName,
            applicationPath: state.applicationPath.trim(),
            applicationBundleId: applicationBundleId,
            key: key,
          ));
    });
  }

  @override
  Future<void> close() async {
    if (_isRecording) {
      _isRecording = false;
      await syncRepository.stopRecording();
    }
    return super.close();
  }
}
