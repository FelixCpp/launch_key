import 'dart:typed_data';

import '../../domain/repositories/app_icon_repository.dart';
import '../datasources/platform_app_icon_datasource.dart';

final class const AppIconRepositoryImpl(
  final PlatformAppIconDatasource platformDatasource,
) implements AppIconRepository {
  @override
  Future<Uint8List?> fetchAppIcon(String path, int sizePx) {
    return platformDatasource.fetchAppIcon(path, sizePx);
  }
}
