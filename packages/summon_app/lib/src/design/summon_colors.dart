import 'package:material_ui/material_ui.dart';

abstract final class SummonSchemes._() {
  static const light = ColorScheme(
    brightness: .light,
    primary: Color(0xFFC93D14),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFF6E7E1),
    onPrimaryContainer: Color(0xFFA8330F),
    // secondary wird nicht verwendet → gleich primary
    secondary: Color(0xFFC93D14),
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFF6E7E1),
    onSecondaryContainer: Color(0xFFA8330F),
    tertiary: Color(0xFF1F8A4C),
    onTertiary: Color(0xFFFFFFFF),
    error: Color(0xFFB42318),
    onError: Color(0xFFFFFFFF),
    errorContainer: Color(0xFFFDE7E4),
    onErrorContainer: Color(0xFF7A1A12),
    surface: Color(0xFFFBFAF8),
    surfaceDim: Color(0xFFEFECE7),
    surfaceBright: Color(0xFFFFFFFF),
    surfaceContainerLowest: Color(0xFFFFFFFF),
    surfaceContainerLow: Color(0xFFF7F5F2),
    surfaceContainer: Color(0xFFF2EFEA),
    surfaceContainerHigh: Color(0xFFECE9E4),
    surfaceContainerHighest: Color(0xFFD3CEC7),
    onSurface: Color(0xFF1C1B1A),
    onSurfaceVariant: Color(0xFF5F5A54),
    outline: Color(0xFFD6D1CA),
    outlineVariant: Color(0xFFE4E1DC),
    inverseSurface: Color(0xFF1C1B1A),
    onInverseSurface: Color(0xFFFBFAF8),
    inversePrimary: Color(0xFFFF7A47),
    shadow: Color(0xFF3C2D1E),
    scrim: Color(0xFF000000),
    surfaceTint: Color(0x00000000),
  );

  static const dark = ColorScheme(
    brightness: .dark,
    primary: Color(0xFFFF7A47),
    onPrimary: Color(0xFF1E0B03),
    primaryContainer: Color(0xFF402E2C),
    onPrimaryContainer: Color(0xFFFF9466),
    secondary: Color(0xFFFF7A47),
    onSecondary: Color(0xFF1E0B03),
    secondaryContainer: Color(0xFF402E2C),
    onSecondaryContainer: Color(0xFFFF9466),
    tertiary: Color(0xFF4ADE80),
    onTertiary: Color(0xFF052E16),
    error: Color(0xFFFF8A80),
    onError: Color(0xFF3B0906),
    errorContainer: Color(0xFF4A1E1B),
    onErrorContainer: Color(0xFFFFB4AB),
    surface: Color(0xFF232328),
    surfaceDim: Color(0xFF1C1C20),
    surfaceBright: Color(0xFF3F3F47),
    surfaceContainerLowest: Color(0xFF1A1A1E),
    surfaceContainerLow: Color(0xFF27272C),
    surfaceContainer: Color(0xFF2B2B31),
    surfaceContainerHigh: Color(0xFF313137),
    surfaceContainerHighest: Color(0xFF4A4A52),
    onSurface: Color(0xFFF3F1EE),
    onSurfaceVariant: Color(0xFFA9A49D),
    outline: Color(0xFF4C4C55),
    outlineVariant: Color(0xFF38383E),
    inverseSurface: Color(0xFFF3F1EE),
    onInverseSurface: Color(0xFF232328),
    inversePrimary: Color(0xFFC93D14),
    shadow: Color(0xFF000000),
    scrim: Color(0xFF000000),
    surfaceTint: Color(0x00000000),
  );
}

class const SummonColors({
  required final Color warning,
  required final Color warningContainer,
}) extends ThemeExtension<SummonColors> {
  static const light = SummonColors(
    warning: Color(0xFF8A5200),
    warningContainer: Color(0xFFFFF3DC),
  );

  static const dark = SummonColors(
    warning: Color(0xFFF5B451),
    warningContainer: Color(0xFF38322C),
  );

  factory fromBrightness(Brightness brightness) {
    return switch (brightness) {
      .light => light,
      .dark => dark,
    };
  }

  @override
  SummonColors copyWith({Color? warning, Color? warningContainer}) =>
      SummonColors(
        warning: warning ?? this.warning,
        warningContainer: warningContainer ?? this.warningContainer,
      );

  @override
  SummonColors lerp(ThemeExtension<SummonColors>? other, double t) {
    if (other is! SummonColors) return this;
    return SummonColors(
      warning: Color.lerp(warning, other.warning, t)!,
      warningContainer: Color.lerp(
        warningContainer,
        other.warningContainer,
        t,
      )!,
    );
  }
}
