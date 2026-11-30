import 'dart:typed_data';

abstract interface class AppIconRepository {
  Future<Uint8List?> fetchAppIcon(String path, int sizePx);
}
