import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain_models/shortcut.dart';

part 'shortcut_conflict.freezed.dart';

/// Wer das Kürzel außer Summon noch belegt.
@freezed
sealed class ShortcutConflictSource with _$ShortcutConflictSource {
  const factory application({
    required String name,
    String? bundleId,
  }) = _Application;

  const factory system() = _System;
}

@freezed
class const ShortcutConflict({
  required final ShortcutConflictSource source,

  /// Was das Kürzel dort auslöst, z.B. "View › Command Palette…".
  required final String action,
}) with _$ShortcutConflict {
  String get sourceName {
    return source.when(
      application: (name, _) => name,
      system: () => 'macOS',
    );
  }
}

extension type const ShortcutConflictMap(
  Map<ShortcutId, List<ShortcutConflict>> value,
) implements Map<ShortcutId, List<ShortcutConflict>> {
  List<ShortcutConflict> of(Shortcut shortcut) {
    return value[shortcut.id] ?? const [];
  }
}

@freezed
class const ShortcutConflictReport({
  required final ShortcutConflictMap conflicts,

  /// Ohne Freigabe unter Bedienungshilfen sind nur Systemkürzel geprüft.
  required final bool isAccessibilityTrusted,
}) with _$ShortcutConflictReport {
  factory initial() {
    return const .new(
      conflicts: ShortcutConflictMap({}),
      // Bis zum ersten Scan keinen Hinweis zeigen.
      isAccessibilityTrusted: true,
    );
  }
}
