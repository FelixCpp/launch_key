import 'dart:async';

import 'package:use_in_case/use_in_case.dart';

import '../../../domain_models/shortcut_key.dart';
import '../repositories/record_shortcut_repository.dart';

typedef AddShortcutInteractorInput = ({
  String name,
  String applicationPath,
  ShortcutKey key,
});

class const AddShortcutInteractor(final RecordShortcutRepository repository)
    implements ParameterizedInteractor<AddShortcutInteractorInput> {
  @override
  FutureOr<void> execute(AddShortcutInteractorInput input) {
    return repository.addShortcut(
      name: input.name,
      applicationPath: input.applicationPath,
      key: input.key,
    );
  }
}
