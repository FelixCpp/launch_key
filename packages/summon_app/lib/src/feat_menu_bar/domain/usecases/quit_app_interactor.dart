import 'dart:async';

import 'package:use_in_case/use_in_case.dart';

import '../repositories/menu_bar_repository.dart';

class const QuitAppInteractor(final MenuBarRepository repository)
    implements Interactor {
  @override
  FutureOr<void> execute(NoInput input) {
    return repository.quitApp();
  }
}
