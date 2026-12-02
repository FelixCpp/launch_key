import '../../../platform_models/application_locator_api.g.dart';

class PlatformShortcutValidationDatasource() {
  final _api = ApplicationLocatorHostApi();

  Future<String?> locateApplication(String bundleId) {
    return _api.locateApplication(bundleId);
  }
}
