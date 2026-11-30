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
