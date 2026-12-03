part of 'record_shortcut_bloc.dart';

@freezed
class const RecordShortcutState({
  required final String name,
  required final String applicationPath,
  required final ShortcutKey? key,
  required final bool isSaving,

  /// Summon-Kürzel, die [duplicatesCheckedFor] schon belegen.
  required final List<String> duplicateNames,

  /// Die Kombination, für die [duplicateNames] gilt. Weicht sie von [key] ab,
  /// läuft die Prüfung noch – das alte Ergebnis bleibt so lange stehen.
  required final ShortcutKey? duplicatesCheckedFor,

  /// Kürzel anderer Apps und von macOS mit derselben Kombination.
  required final ForeignConflictCheck? foreignConflicts,
}) with _$RecordShortcutState {
  factory initial({
    required String name,
    required String applicationPath,
  }) {
    return .new(
      name: name,
      applicationPath: applicationPath,
      key: null,
      isSaving: false,
      duplicateNames: const [],
      duplicatesCheckedFor: null,
      foreignConflicts: null,
    );
  }

  bool get canSave {
    return name.trim().isNotEmpty &&
        applicationPath.trim().isNotEmpty &&
        key?.hasModifier == true &&
        // Zwei Summon-Kürzel auf derselben Kombination: nur eines würde auslösen.
        duplicatesCheckedFor == key &&
        duplicateNames.isEmpty &&
        !isSaving;
  }
}

@freezed
sealed class ForeignConflictCheck with _$ForeignConflictCheck {
  /// [previous]: Ergebnis der vorigen Prüfung, bleibt bis zum neuen sichtbar.
  const factory checking({ShortcutKeyConflicts? previous}) = _Checking;
  const factory done(ShortcutKeyConflicts result) = _Done;
  const factory failed() = _Failed;
}

extension ForeignConflictCheckResult on ForeignConflictCheck {
  /// Das neueste bekannte Ergebnis, auch während neu geprüft wird.
  ShortcutKeyConflicts? get latestResult {
    return when(
      checking: (previous) => previous,
      done: (result) => result,
      failed: () => null,
    );
  }
}
