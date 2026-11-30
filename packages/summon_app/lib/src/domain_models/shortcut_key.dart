import 'package:freezed_annotation/freezed_annotation.dart';

part 'shortcut_key.freezed.dart';

@freezed
class const ShortcutKey({
  required final String letter,
  required final bool isCmd,
  required final bool isShift,
  required final bool isCtrl,
  required final bool isOption,
}) with _$ShortcutKey;
