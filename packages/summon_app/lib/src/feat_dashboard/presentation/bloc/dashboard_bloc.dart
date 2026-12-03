import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:use_in_case/use_in_case.dart';

import '../../../domain_models/shortcut.dart';
import '../../../feat_app_activity/domain/repositories/app_activity_repository.dart';
import '../../../feat_app_activity/domain/usecases/toggle_activity_interactor.dart';
import '../../../feat_menu_bar/domain/repositories/menu_bar_repository.dart';
import '../../../feat_menu_bar/domain/usecases/quit_app_interactor.dart';
import '../../../feat_shortcut_conflicts/domain/models/shortcut_conflict.dart';
import '../../../feat_shortcut_conflicts/domain/repositories/shortcut_conflicts_repository.dart';
import '../../../feat_shortcut_validation/domain/models/application_status.dart';
import '../../../feat_shortcut_validation/domain/repositories/shortcut_validation_repository.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../../domain/usecases/remove_shortcut_interactor.dart';

part 'dashboard_bloc.freezed.dart';
part 'dashboard_state.dart';
part 'dashboard_event.dart';

class DashboardBloc(
  final DashboardRepository repository,
  final MenuBarRepository menuBarRepository,
  final AppActivityRepository activityRepository,
  final ShortcutValidationRepository validationRepository,
  final ShortcutConflictsRepository conflictsRepository,
) extends Bloc<DashboardEvent, DashboardState>
    with BlocPresentationMixin<DashboardState, DashboardUiEvent> {
  final remove = RemoveShortcutInteractor(repository);
  final quit = QuitAppInteractor(menuBarRepository);
  final toggle = ToggleActivityInteractor(activityRepository);

  this : super(.initial()) {
    on<_OnSetup>((event, emit) async {
      await Future.wait([
        emit.forEach(
          repository.observeShortcuts(),
          onData: (shortcuts) {
            add(const .onScanConflicts());
            return _applyFilter(
              state.copyWith(
                shortcuts: shortcuts,
                duplicates: .fromShortcuts(shortcuts),
              ),
            );
          },
        ),
        emit.forEach(
          conflictsRepository.observeReport(),
          onData: (report) => state.copyWith(conflicts: report),
        ),
        // Beim Öffnen des Panels neu scannen: inzwischen können Apps gestartet
        // oder die Bedienungshilfen freigegeben worden sein.
        emit.onEach(
          menuBarRepository.observePanelVisibility().where((isVisible) {
            return isVisible;
          }),
          onData: (_) => add(const .onScanConflicts()),
        ),
        emit.forEach(
          activityRepository.observeIsActive(),
          onData: (isActive) => state.copyWith(isAppActive: isActive),
        ),
        emit.forEach(
          validationRepository.observeApplicationStatus(),
          onData: (status) => state.copyWith(applicationStatus: status),
        ),
      ]);
    });

    on<_OnToggle>((event, emit) {
      return toggle.run();
    }, transformer: restartable());

    on<_OnRemove>((event, emit) {
      return remove.run(event.shortcut);
    }, transformer: droppable());

    on<_OnAddShortcut>((event, emit) {
      emitPresentation(const .onNavigateToAppLibrary());
    }, transformer: droppable());

    on<_OnDismissRelocation>((event, emit) {
      return validationRepository.dismissRelocation(
        event.shortcut.applicationId,
      );
    });

    on<_OnScanConflicts>((event, emit) {
      return conflictsRepository.scan(state.shortcuts);
    }, transformer: sequential());

    on<_OnRequestAccessibility>((event, emit) {
      return conflictsRepository.requestAccessibility();
    }, transformer: droppable());

    on<_OnFilterChanged>((event, emit) {
      emit(_applyFilter(state.copyWith(filterText: event.filter)));
    }, transformer: sequential());
  }

  static DashboardState _applyFilter(DashboardState state) {
    return state.copyWith(
      filteredShortcuts: state.shortcuts.matching(state.filterText),
    );
  }
}
