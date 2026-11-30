import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain_models/shortcut_key.dart';
import '../../../feat_shortcut_sync/domain/repositories/shortcut_sync_repository.dart';
import '../../domain/repositories/add_shortcut_repository.dart';

part 'add_shortcut_bloc.freezed.dart';
part 'add_shortcut_state.dart';
part 'add_shortcut_event.dart';

class AddShortcutBloc(
  final AddShortcutRepository repository,
  final ShortcutSyncRepository syncRepository,
) extends Bloc<AddShortcutEvent, AddShortcutState> {
  this : super(.initial()) {
    on<_OnSetup>((event, emit) {
      return syncRepository.startRecording();
    });
    on<_OnNameChanged>((event, emit) {
      emit(state.copyWith(name: event.name));
    });
    on<_OnApplicationPathChanged>((event, emit) {
      emit(state.copyWith(applicationPath: event.applicationPath));
    });
    on<_OnKeyRecorded>((event, emit) {
      emit(state.copyWith(key: event.key));
    });
    on<_OnSave>((event, emit) async {
      final key = state.key;
      if (!state.canSave || key == null) {
        return;
      }
      emit(state.copyWith(status: .saving));
      await repository.addShortcut(
        .new(
          name: state.name.trim(),
          applicationPath: state.applicationPath.trim(),
          isActive: true,
          key: key,
        ),
      );
      emit(state.copyWith(status: .saved));
    });
  }

  @override
  Future<void> close() async {
    await syncRepository.stopRecording();
    return super.close();
  }
}
