import 'package:material_ui/material_ui.dart';

/// Eckenradien der App. Durchgehend abgerundet, aber nie rund: Material setzt
/// für Buttons, Icon-Buttons und Indikatoren von Haus aus `StadiumBorder`
/// bzw. `CircleBorder`, beides wird im Theme auf diese Radien gezogen.
abstract final class SummonRadii._() {
  /// Kleine Flächen: Keycaps, Badges, Chips, Tooltips.
  static const small = BorderRadius.all(Radius.circular(6));

  /// Controls: Buttons, Icon-Buttons, Eingabefelder, Menüs.
  static const medium = BorderRadius.all(Radius.circular(10));

  /// Große Flächen: Karten, Dialoge, Sheets.
  static const large = BorderRadius.all(Radius.circular(14));
}

/// [SummonRadii] als `OutlinedBorder`, direkt verwendbar in `shape:`.
abstract final class SummonShapes._() {
  static const small = RoundedRectangleBorder(borderRadius: SummonRadii.small);
  static const medium = RoundedRectangleBorder(borderRadius: SummonRadii.medium);
  static const large = RoundedRectangleBorder(borderRadius: SummonRadii.large);
}
