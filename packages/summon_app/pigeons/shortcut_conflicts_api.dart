import 'package:pigeon/pigeon.dart';

@ConfigurePigeon(
  PigeonOptions(
    dartOut: 'lib/src/platform_models/shortcut_conflicts_api.g.dart',
    swiftOut: 'macos/Runner/ShortcutConflictsApi.g.swift',
    // PigeonError is already defined in HotKeysApi.g.swift (same Swift module).
    swiftOptions: SwiftOptions(includeErrorClass: false),
    dartPackageName: 'summon',
  ),
)
/// Ein Summon-Kürzel, für das Konflikte gesucht werden sollen.
class ConflictQueryDto {
  ConflictQueryDto({
    required this.shortcutId,
    required this.letter,
    required this.isCmd,
    required this.isShift,
    required this.isCtrl,
    required this.isOption,
  });

  final int shortcutId;
  final String letter;
  final bool isCmd;
  final bool isShift;
  final bool isCtrl;
  final bool isOption;
}

enum ConflictSourceType {
  /// Menüeintrag einer laufenden App.
  application,

  /// Tastaturkurzbefehl von macOS (Systemeinstellungen › Tastatur).
  system,
}

class ShortcutConflictDto {
  ShortcutConflictDto({
    required this.shortcutId,
    required this.sourceType,
    required this.sourceName,
    required this.action,
    this.sourceBundleId,
  });

  final int shortcutId;
  final ConflictSourceType sourceType;

  /// Name der App bzw. "macOS".
  final String sourceName;
  final String? sourceBundleId;

  /// Was der Shortcut dort auslöst, z.B. "View › Command Palette…".
  final String action;
}

@HostApi()
abstract class ShortcutConflictsHostApi {
  /// Ob Summon unter Bedienungshilfen freigegeben ist. Ohne Freigabe lassen sich die
  /// Menüs anderer Apps nicht lesen; Systemkürzel werden trotzdem geprüft.
  bool isAccessibilityTrusted();

  /// Zeigt den macOS-Dialog zur Freigabe und öffnet die passende Systemeinstellung.
  void requestAccessibility();

  /// Durchsucht die Menüs aller laufenden Apps und die Systemkürzel nach [shortcuts].
  @async
  List<ShortcutConflictDto> scan(List<ConflictQueryDto> shortcuts);
}
