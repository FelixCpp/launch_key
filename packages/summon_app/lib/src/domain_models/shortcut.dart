import 'package:freezed_annotation/freezed_annotation.dart';

import 'shortcut_key.dart';

part 'shortcut.freezed.dart';

@freezed
class const Shortcut({
  required final int id,
  required final String name,
  required final String applicationPath,
  required final bool isActive,
  required final ShortcutKey key,
}) with _$Shortcut;

/// Auswahl aus einer Liste von Shortcuts.
extension ShortcutQueries on Iterable<Shortcut> {
  /// Alle Shortcuts, deren Name [query] enthält.
  ///
  /// Groß-/Kleinschreibung und umgebende Leerzeichen werden ignoriert, ein
  /// leeres [query] lässt die Liste unverändert.
  List<Shortcut> matching(String query) {
    final needle = query.trim().toLowerCase();
    if (needle.isEmpty) {
      return toList();
    }

    return where((shortcut) {
      return shortcut.name.toLowerCase().contains(needle);
    }).toList();
  }
}
