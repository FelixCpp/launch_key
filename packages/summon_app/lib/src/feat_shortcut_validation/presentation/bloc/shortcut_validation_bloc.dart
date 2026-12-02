import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../feat_menu_bar/domain/repositories/menu_bar_repository.dart';
import '../../domain/repositories/shortcut_validation_repository.dart';

part 'shortcut_validation_bloc.freezed.dart';
part 'shortcut_validation_event.dart';
part 'shortcut_validation_state.dart';

class ShortcutValidationBloc(
  final ShortcutValidationRepository repository,
  final MenuBarRepository menuBarRepository,
) extends Bloc<ShortcutValidationEvent, ShortcutValidationState> {
  this : super(const .new()) {
    on<_OnSetup>((event, emit) async {
      add(const .onValidate());

      await emit.onEach(
        menuBarRepository.observePanelVisibility().where((isVisible) {
          return isVisible;
        }),
        onData: (_) => add(const .onValidate()),
      );
    });

    on<_OnValidate>((event, emit) {
      return repository.validate();
    }, transformer: droppable());
  }
}
