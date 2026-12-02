import 'dart:async';

import 'package:file/file.dart';

import '../../../data_conversions/application_entity.dart';
import '../../../domain_models/application.dart';
import '../../domain/models/application_status.dart';
import '../../domain/models/application_validation_result.dart';
import '../../domain/repositories/shortcut_validation_repository.dart';
import '../datasources/local_shortcut_validation_datasource.dart';
import '../datasources/platform_shortcut_validation_datasource.dart';

final class ShortcutValidationRepositoryImpl(
  final LocalShortcutValidationDatasource localDatasource,
  final PlatformShortcutValidationDatasource platformDatasource,
  final FileSystem fileSystem,
) implements ShortcutValidationRepository {
  final _statusController = StreamController<ApplicationStatusMap>.broadcast();
  var _status = const ApplicationStatusMap({});

  @override
  Future<void> validate() async {
    final entities = await localDatasource.getApplicationsInUse();
    final applications = entities.map((entity) => entity.toDomain());
    final results = await Future.wait(applications.map(_validate));

    final status = <ApplicationId, ApplicationStatus>{};

    for (final result in results) {
      final id = result.application.id;

      final ApplicationStatus? newStatus = result.when(
        // Der Hinweis auf eine Neuverknüpfung bleibt stehen, bis der Nutzer
        // ihn wegklickt – ein "fehlt" dagegen nicht, die App ist ja wieder da.
        valid: (_) => _status[id]?.relocatedOrNull,
        moved: (_, newPath) => .relocated(newPath),
        missing: (_) => const .missing(),
      );

      if (newStatus != null) {
        status[id] = newStatus;
      }

      if (result.newPath case final newPath?) {
        await localDatasource.updateApplicationPath(id, newPath);
      }
    }

    _publish(ApplicationStatusMap(status));
  }

  @override
  Stream<ApplicationStatusMap> observeApplicationStatus() async* {
    yield _status;
    yield* _statusController.stream;
  }

  @override
  Future<void> dismissRelocation(ApplicationId applicationId) async {
    final current = _status[applicationId];
    if (current == null || current.isMissing) {
      return;
    }

    _publish(ApplicationStatusMap({..._status}..remove(applicationId)));
  }

  @override
  Future<void> close() {
    return _statusController.close();
  }

  void _publish(ApplicationStatusMap status) {
    _status = ApplicationStatusMap(Map.unmodifiable(status));
    _statusController.add(_status);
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

extension on ApplicationValidationResult {
  ApplicationPath? get newPath {
    return maybeWhen(
      moved: (_, newPath) => newPath,
      orElse: () => null,
    );
  }
}

extension on ApplicationStatus {
  bool get isMissing => maybeWhen(
    missing: () => true,
    orElse: () => false,
  );

  ApplicationStatus? get relocatedOrNull {
    return maybeWhen(
      relocated: (_) => this,
      orElse: () => null,
    );
  }
}
