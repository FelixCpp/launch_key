import 'package:material_ui/material_ui.dart';

abstract final class SummonSpacings._() {
  static const xxs = 2.0;
  static const xs = 4.0;
  static const s = 8.0;
  static const m = 12.0;
  static const l = 16.0;
  static const xl = 24.0;
  static const xxl = 32.0;

  static const pagePadding = EdgeInsets.all(l);
  static const cardPadding = EdgeInsets.all(m);
  static const chipPadding = EdgeInsets.symmetric(horizontal: s, vertical: s);
  static const listPadding = EdgeInsets.symmetric(horizontal: m, vertical: s);
  static const barPadding = EdgeInsets.all(m);
  static const appBarActionsPadding = EdgeInsets.symmetric(horizontal: s);
}
