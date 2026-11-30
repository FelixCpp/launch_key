import 'package:pigeon/pigeon.dart';

@ConfigurePigeon(
  PigeonOptions(
    dartOut: 'lib/src/platform_models/hotkeys_api.g.dart',
    swiftOut: 'macos/Runner/HotKeysApi.g.swift',
    dartPackageName: 'summon',
  ),
)
class ShortcutDto {
  ShortcutDto({
    required this.id,
    required this.applicationPath,
    required this.letter,
    required this.isCmd,
    required this.isShift,
    required this.isCtrl,
    required this.isOption,
  });

  final int id;
  final String applicationPath;
  final String letter;
  final bool isCmd;
  final bool isShift;
  final bool isCtrl;
  final bool isOption;
}

enum ShortcutSyncErrorType {
  unknownKey,
  alreadyTaken,
  system,
}

class ShortcutSyncErrorDto {
  ShortcutSyncErrorDto({
    required this.shortcutId,
    required this.type,
    this.osStatus,
  });

  final int shortcutId;
  final ShortcutSyncErrorType type;
  final int? osStatus;
}

@HostApi()
abstract class HotKeysHostApi {
  List<ShortcutSyncErrorDto> sync(List<ShortcutDto> shortcuts);
}

@FlutterApi()
abstract class HotKeysFlutterApi {
  void onHotKeyPressed(int shortcutId);
}
