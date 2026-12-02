import '../../../domain_models/application.dart';
import '../models/application_status.dart';

abstract interface class ShortcutValidationRepository {
  Future<void> validate();

  Stream<ApplicationStatusMap> observeApplicationStatus();

  Future<void> dismissRelocation(ApplicationId applicationId);

  Future<void> close();
}
