import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain_models/shortcut.dart';

part 'shortcut_conflict.freezed.dart';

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
  required final bool isAccessibilityTrusted,
}) with _$ShortcutConflictReport {
  factory initial() {
    return const .new(
      conflicts: ShortcutConflictMap({}),
      isAccessibilityTrusted: true,
    );
  }
}

typedef ShortcutKeyConflicts = ({
  List<ShortcutConflict> conflicts,
  bool isAccessibilityTrusted,
});
