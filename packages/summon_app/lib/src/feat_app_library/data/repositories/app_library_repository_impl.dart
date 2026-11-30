import 'dart:typed_data';

import '../../../platform_models/installed_apps_api.g.dart';
import '../../domain/models/installed_app.dart';
import '../../domain/repositories/app_library_repository.dart';
import '../datasources/platform_app_library_datasource.dart';

final class const AppLibraryRepositoryImpl(
  final PlatformAppLibraryDatasource platformDatasource,
) implements AppLibraryRepository {
  @override
  Future<List<InstalledApp>> fetchInstalledApps() async {
    final dtos = await platformDatasource.fetchInstalledApps();
    return dtos.map((dto) => dto.toDomain()).toList();
  }

  @override
  Future<Uint8List?> fetchAppIcon(String path, int sizePx) {
    return platformDatasource.fetchAppIcon(path, sizePx);
  }
}

extension on InstalledAppDto {
  InstalledApp toDomain() {
    return .new(
      name: name,
      bundleId: bundleId,
      path: path,
    );
  }
}
