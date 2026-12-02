import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/repositories/menu_bar_repository.dart';

part 'menu_bar_bloc.freezed.dart';
part 'menu_bar_state.dart';
part 'menu_bar_event.dart';

class MenuBarBloc(
  final MenuBarRepository repository,
) extends Bloc<MenuBarEvent, MenuBarState>
    with BlocPresentationMixin<MenuBarState, MenuBarUiEvent> {
  this : super(.initial()) {
    on<_OnSetup>((event, emit) {
      return emit.onEach(
        repository.observePanelVisibility(),
        onData: (isVisible) {
          emit(state.copyWith(isPanelVisible: isVisible));

          if (isVisible) {
            emitPresentation(const .onPanelVisible());
          }

          if (!isVisible) {
            emitPresentation(const .onPanelHidden());
          }
        },
      );
    });
  }
}
