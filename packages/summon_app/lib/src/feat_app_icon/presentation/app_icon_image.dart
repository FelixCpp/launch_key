import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

typedef AppIconLoader = Future<Uint8List?> Function(String path, int sizePx);

class const AppIconImage({
  required final String path,
  required final int sizePx,
  required final AppIconLoader loader,
}) extends ImageProvider<AppIconImage> {
  @override
  Future<AppIconImage> obtainKey(ImageConfiguration configuration) {
    return SynchronousFuture(this);
  }

  @override
  ImageStreamCompleter loadImage(
    AppIconImage key,
    ImageDecoderCallback decode,
  ) {
    return MultiFrameImageStreamCompleter(
      codec: _load(key, decode),
      scale: 1.0,
      debugLabel: 'AppIcon(${key.path})',
    );
  }

  Future<ui.Codec> _load(AppIconImage key, ImageDecoderCallback decode) async {
    final bytes = await key.loader(key.path, key.sizePx);
    if (bytes == null || bytes.isEmpty) {
      throw StateError('No icon for ${key.path}');
    }
    return decode(await ui.ImmutableBuffer.fromUint8List(bytes));
  }

  @override
  bool operator ==(covariant AppIconImage other) {
    return other.path == path && other.sizePx == sizePx;
  }

  @override
  int get hashCode => Object.hash(path, sizePx);
}
