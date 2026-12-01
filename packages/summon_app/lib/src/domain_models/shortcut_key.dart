import 'package:freezed_annotation/freezed_annotation.dart';

part 'shortcut_key.freezed.dart';

@freezed
class const ShortcutKey({
  required final String letter,
  required final bool isCmd,
  required final bool isShift,
  required final bool isCtrl,
  required final bool isOption,
}) with _$ShortcutKey {
  /// Display symbols in macOS order: \u2303 \u2325 \u21E7 \u2318, followed by the key.
  List<String> get displayCodes {
    return [
      if (isCtrl) "\u2303",
      if (isOption) "\u2325",
      if (isShift) "\u21E7",
      if (isCmd) "\u2318",
      letter.toUpperCase(),
    ];
  }
}
