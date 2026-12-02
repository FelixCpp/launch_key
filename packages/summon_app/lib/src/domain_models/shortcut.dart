import 'package:freezed_annotation/freezed_annotation.dart';

import 'application.dart';
import 'shortcut_key.dart';

export 'application.dart';

part 'shortcut.freezed.dart';

extension type const ShortcutId(int value) implements int {}

extension type const ShortcutName(String value) implements String {}

extension type const ShortcutIsActive(bool value) implements bool {}

@freezed
class const Shortcut({
  required final ShortcutId id,
  required final ShortcutName name,
  required final ApplicationId applicationId,
  required final ApplicationName applicationName,
  required final ApplicationPath applicationPath,
  required final ApplicationBundleId applicationBundleId,
  required final ShortcutIsActive isActive,
  required final ShortcutKey key,
}) with _$Shortcut;

extension ShortcutQueries on Iterable<Shortcut> {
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
