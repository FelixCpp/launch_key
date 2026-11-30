import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain_models/shortcut.dart';
import '../../domain/repositories/dashboard_repository.dart';

part 'dashboard_bloc.freezed.dart';
part 'dashboard_state.dart';
part 'dashboard_event.dart';

class DashboardBloc(final DashboardRepository repository)
    extends Bloc<DashboardEvent, DashboardState> {
  this : super(.initial()) {
    on<_OnSetup>((event, emit) {
      return emit.forEach(
        repository.observeShortcuts(),
        onData: (shortcuts) {
          return state.copyWith(shortcuts: shortcuts);
        },
      );
    });
  }
}
