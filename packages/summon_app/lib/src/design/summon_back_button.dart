import 'package:flutter/cupertino.dart';
import 'package:material_ui/material_ui.dart';

class const SummonBackButton({
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // `Center`, weil die AppBar nur direkte `IconButton`s selbst zentriert – sonst würde
    // der Button auf die volle Leading-Fläche aufgezogen.
    return Center(
      child: IconButton(
        tooltip: 'Zurück',
        onPressed: () => Navigator.of(context).pop(),
        icon: const Icon(CupertinoIcons.chevron_back),
      ),
    );
  }
}
