import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:use_in_case/use_in_case.dart';

import '../../../domain_models/shortcut.dart';
import '../../../feat_menu_bar/domain/repositories/menu_bar_repository.dart';
import '../../../feat_menu_bar/domain/usecases/quit_app_interactor.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../../domain/usecases/remove_shortcut_interactor.dart';
import '../../domain/usecases/toggle_shortcut_interactor.dart';

part 'dashboard_bloc.freezed.dart';
part 'dashboard_state.dart';
part 'dashboard_event.dart';

class DashboardBloc(
  final DashboardRepository repository,
  final MenuBarRepository menuBarRepository,
) extends Bloc<DashboardEvent, DashboardState> {
  final remove = RemoveShortcutInteractor(repository);
  final toggle = ToggleShortcutInteractor(repository);
  final quit = QuitAppInteractor(menuBarRepository);

  this : super(.initial()) {
    on<_OnSetup>((event, emit) {
      return emit.forEach(
        repository.observeShortcuts(),
        onData: (shortcuts) {
          return state.copyWith(shortcuts: shortcuts);
        },
      );
    });

    on<_OnToggle>((event, emit) {
      return toggle.run(event.shortcut);
    }, transformer: restartable());

    on<_OnRemove>((event, emit) {
      return remove.run(event.shortcut);
    }, transformer: droppable());

    on<_OnClose>((event, emit) {
      return quit.run();
    }, transformer: droppable());
  }
}
