import '../models/installed_app.dart';

abstract interface class AppLibraryRepository {
  Future<List<InstalledApp>> fetchInstalledApps();
  Future<InstalledApp?> pickAppFromDisk();
}
