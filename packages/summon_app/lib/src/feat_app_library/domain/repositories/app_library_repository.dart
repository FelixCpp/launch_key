import 'dart:typed_data';

import '../models/installed_app.dart';

abstract interface class AppLibraryRepository {
  Future<List<InstalledApp>> fetchInstalledApps();
  Future<Uint8List?> fetchAppIcon(String path, int sizePx);
}
