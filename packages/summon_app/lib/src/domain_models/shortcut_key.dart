import 'package:freezed_annotation/freezed_annotation.dart';

import 'shortcut_key_modifier.dart';

part 'shortcut_key.freezed.dart';

@freezed
class const ShortcutKey({
  required final String letter,
  required final bool isCmd,
  required final bool isShift,
  required final bool isCtrl,
  required final bool isOption,
}) with _$ShortcutKey {
  List<String> get displayCodes {
    return [
      for (final modifier in ShortcutKeyModifier.values)
        if (has(modifier)) modifier.displayValue,
      letter.toUpperCase(),
    ];
  }

  bool has(ShortcutKeyModifier modifier) {
    return switch (modifier) {
      .ctrl => isCtrl,
      .option => isOption,
      .shift => isShift,
      .cmd => isCmd,
    };
  }

  /// Ein globales Kürzel ohne Sondertaste würde normales Tippen abfangen.
  bool get hasModifier => ShortcutKeyModifier.values.any(has);

  int get modifierCount => ShortcutKeyModifier.values.where(has).length;

  ShortcutKey toggled(ShortcutKeyModifier modifier) {
    return switch (modifier) {
      .ctrl => copyWith(isCtrl: !isCtrl),
      .option => copyWith(isOption: !isOption),
      .shift => copyWith(isShift: !isShift),
      .cmd => copyWith(isCmd: !isCmd),
    };
  }
}
