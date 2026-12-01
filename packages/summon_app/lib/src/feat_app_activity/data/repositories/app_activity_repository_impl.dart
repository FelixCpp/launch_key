import 'dart:async';

import '../../domain/repositories/app_activity_repository.dart';
import '../datasources/local_app_activity_datasource.dart';
import '../datasources/platform_app_activity_datasource.dart';

final class AppActivityRepositoryImpl(
  final LocalAppActivityDatasource localDatasource,
  final PlatformAppActivityDatasource platformDatasource,
) implements AppActivityRepository {
  StreamSubscription<void>? _subscription;

  @override
  Future<bool> isActive() {
    return localDatasource.isActive();
  }

  @override
  Stream<bool> observeIsActive() {
    return localDatasource.observeIsActive().distinct();
  }

  @override
  Future<void> setActive(bool isActive) {
    return localDatasource.setActive(isActive);
  }

  @override
  Future<void> startSync() async {
    await _subscription?.cancel();
    _subscription = observeIsActive()
        .asyncMap(platformDatasource.setActive)
        .listen(null);
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
  }
}
