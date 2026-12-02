import '../../../domain_models/application.dart';
import '../models/application_validation_result.dart';

abstract interface class ShortcutValidationRepository {
  Future<List<ApplicationValidationResult>> validateApplications();

  Future<void> relocateApplication(
    ApplicationId applicationId,
    ApplicationPath newPath,
  );
}
