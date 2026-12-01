import '../../../platform_models/app_activity_api.g.dart';

class PlatformAppActivityDatasource {
  final _api = AppActivityHostApi();

  Future<void> setActive(bool isActive) {
    return _api.setActive(isActive);
  }
}
