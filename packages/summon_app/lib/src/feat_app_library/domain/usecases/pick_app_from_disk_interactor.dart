import 'package:use_in_case/use_in_case.dart';

import '../models/installed_app.dart';
import '../repositories/app_library_repository.dart';

class const PickAppFromDiskInteractor(final AppLibraryRepository repository)
    implements ResultInteractor<InstalledApp?> {
  @override
  Future<InstalledApp?> execute(NoInput input) {
    return repository.pickAppFromDisk();
  }
}
