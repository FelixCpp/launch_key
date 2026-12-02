import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'summon_colors.dart';
import 'summon_shapes.dart';
import 'summon_spacings.dart';

abstract final class SummonTheme._() {
  static ThemeData light = _build(SummonSchemes.light);
  static ThemeData dark = _build(SummonSchemes.dark);

  static ThemeData _build(ColorScheme scheme) {
    // Basis mit Geometrie (Größen, Gewichte, Zeilenhöhen): Die Standard-TextTheme von
    // ThemeData enthält nur Farben/Familie – Größen kommen sonst erst in Theme.of() dazu,
    // und das erreicht Komponenten-Themes wie appBarTheme.titleTextStyle nicht.
    final textTheme = GoogleFonts.interTextTheme(Typography.englishLike2021)
        .apply(
          displayColor: scheme.onSurface,
          bodyColor: scheme.onSurface,
          decorationColor: scheme.onSurface,
        );

    const border = OutlineInputBorder(
      borderRadius: SummonRadii.medium,
      borderSide: BorderSide.none,
    );
    final errorBorder = OutlineInputBorder(
      borderRadius: SummonRadii.medium,
      borderSide: BorderSide(color: scheme.error),
    );

    const buttonStyle = ButtonStyle(
      shape: WidgetStatePropertyAll(SummonShapes.medium),
      visualDensity: .standard,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: scheme.brightness,
      colorScheme: scheme,
      textTheme: textTheme,
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: scheme.surfaceContainerHigh,
        hintStyle: textTheme.bodyLarge?.copyWith(
          color: scheme.onSurfaceVariant,
        ),
        labelStyle: textTheme.bodyLarge?.copyWith(
          color: scheme.onSurfaceVariant,
        ),
        prefixIconColor: scheme.onSurfaceVariant,
        suffixIconColor: scheme.onSurfaceVariant,
        border: border,
        enabledBorder: border,
        focusedBorder: border,
        disabledBorder: border,
        errorBorder: errorBorder,
        focusedErrorBorder: errorBorder,
      ),
      visualDensity: .standard,
      materialTapTargetSize: .shrinkWrap,
      textButtonTheme: const TextButtonThemeData(style: buttonStyle),
      filledButtonTheme: const FilledButtonThemeData(style: buttonStyle),
      outlinedButtonTheme: const OutlinedButtonThemeData(style: buttonStyle),
      elevatedButtonTheme: const ElevatedButtonThemeData(style: buttonStyle),
      iconButtonTheme: const IconButtonThemeData(style: buttonStyle),
      segmentedButtonTheme: const SegmentedButtonThemeData(style: buttonStyle),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        shape: SummonShapes.medium,
      ),
      searchBarTheme: const SearchBarThemeData(
        shape: WidgetStatePropertyAll(SummonShapes.medium),
      ),
      searchViewTheme: const SearchViewThemeData(shape: SummonShapes.large),
      navigationBarTheme: const NavigationBarThemeData(
        indicatorShape: SummonShapes.medium,
      ),
      popupMenuTheme: const PopupMenuThemeData(shape: SummonShapes.medium),
      menuTheme: const MenuThemeData(
        style: MenuStyle(shape: WidgetStatePropertyAll(SummonShapes.medium)),
      ),
      listTileTheme: const ListTileThemeData(shape: SummonShapes.medium),
      cardTheme: const CardThemeData(shape: SummonShapes.large),
      dialogTheme: const DialogThemeData(shape: SummonShapes.large),
      bottomSheetTheme: const BottomSheetThemeData(shape: SummonShapes.large),
      snackBarTheme: const SnackBarThemeData(shape: SummonShapes.medium),
      chipTheme: const ChipThemeData(shape: SummonShapes.small),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: scheme.inverseSurface,
          borderRadius: SummonRadii.small,
        ),
      ),
      appBarTheme: AppBarThemeData(
        centerTitle: false,
        titleSpacing: 0,
        titleTextStyle: textTheme.titleMedium,
        elevation: 0,
        backgroundColor: scheme.surface,
        actionsPadding: SummonSpacings.appBarActionsPadding,
      ),
      extensions: [SummonColors.fromBrightness(scheme.brightness)],
    );
  }
}

extension ConvenienceGetters on BuildContext {
  ColorScheme get colors => ColorScheme.of(this);
  SummonColors get colorsExt =>
      Theme.of(this).extension<SummonColors>() ?? SummonColors.light;
  TextTheme get textTheme => TextTheme.of(this);
}
