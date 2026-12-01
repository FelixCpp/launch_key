import 'package:material_ui/material_ui.dart';

abstract final class SummonRadii._() {
  static const small = BorderRadius.all(Radius.circular(6));
  static const medium = BorderRadius.all(Radius.circular(10));
  static const large = BorderRadius.all(Radius.circular(14));
}

abstract final class SummonShapes._() {
  static const small = RoundedRectangleBorder(borderRadius: SummonRadii.small);
  static const medium = RoundedRectangleBorder(
    borderRadius: SummonRadii.medium,
  );
  static const large = RoundedRectangleBorder(borderRadius: SummonRadii.large);
}
