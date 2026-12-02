/// Sondertasten eines Kürzels, in der unter macOS üblichen Anzeigereihenfolge
/// `⌃ ⌥ ⇧ ⌘`.
enum ShortcutKeyModifier {
  ctrl,
  option,
  shift,
  cmd;

  String get displayValue {
    return switch (this) {
      ctrl => "⌃",
      option => "⌥",
      shift => "⇧",
      cmd => "⌘",
    };
  }

  String get displayName {
    return switch (this) {
      ctrl => "Control",
      option => "Option",
      shift => "Shift",
      cmd => "Command",
    };
  }
}
