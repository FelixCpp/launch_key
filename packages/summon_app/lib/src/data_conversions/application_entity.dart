import '../data_database/summon_database.dart';
import '../domain_models/application.dart';

extension ApplicationEntityToDomain on ApplicationEntity {
  Application toDomain() {
    return .new(
      id: ApplicationId(id),
      name: ApplicationName(name),
      path: ApplicationPath(path),
      bundleId: ApplicationBundleId(bundleId),
    );
  }
}
