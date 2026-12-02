import 'package:file/file.dart';

import '../../../data_conversions/application_entity.dart';
import '../../../domain_models/application.dart';
import '../../domain/models/application_validation_result.dart';
import '../../domain/repositories/shortcut_validation_repository.dart';
import '../datasources/local_shortcut_validation_datasource.dart';
import '../datasources/platform_shortcut_validation_datasource.dart';

final class const ShortcutValidationRepositoryImpl(
  final LocalShortcutValidationDatasource localDatasource,
  final PlatformShortcutValidationDatasource platformDatasource,
  final FileSystem fileSystem,
) implements ShortcutValidationRepository {
  @override
  Future<List<ApplicationValidationResult>> validateApplications() async {
    final entities = await localDatasource.getApplicationsInUse();
    final applications = entities.map((entity) => entity.toDomain());

    return Future.wait(applications.map(_validate));
  }

  @override
  Future<void> relocateApplication(
    ApplicationId applicationId,
    ApplicationPath newPath,
  ) {
    return localDatasource.updateApplicationPath(applicationId, newPath);
  }

  Future<ApplicationValidationResult> _validate(Application application) async {
    if (await _exists(application.path)) {
      return .valid(application);
    }

    final newPath = await platformDatasource.locateApplication(
      application.bundleId,
    );

    if (newPath != null) {
      return .moved(application, ApplicationPath(newPath));
    }

    return .missing(application);
  }

  Future<bool> _exists(String path) async {
    final type = await fileSystem.type(path);
    return type != .notFound;
  }
}
