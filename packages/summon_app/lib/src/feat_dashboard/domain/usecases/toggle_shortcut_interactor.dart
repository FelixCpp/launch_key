import 'dart:async';

import 'package:use_in_case/use_in_case.dart';

import '../../../domain_models/shortcut.dart';
import '../repositories/dashboard_repository.dart';

class const ToggleShortcutInteractor(final DashboardRepository repository)
    implements ParameterizedInteractor<Shortcut> {
  @override
  FutureOr<void> execute(Shortcut input) {
    return repository.toggle(input);
  }
}
