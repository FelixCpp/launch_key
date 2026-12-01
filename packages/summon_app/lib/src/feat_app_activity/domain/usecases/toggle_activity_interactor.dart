import 'dart:async';

import 'package:use_in_case/use_in_case.dart';

import '../repositories/app_activity_repository.dart';

/// Schaltet Summon zwischen aktiv und stumm um.
class const ToggleActivityInteractor(final AppActivityRepository repository)
    implements Interactor {
  @override
  Future<void> execute(NoInput input) async {
    final isActive = await repository.isActive();
    await repository.setActive(!isActive);
  }
}
