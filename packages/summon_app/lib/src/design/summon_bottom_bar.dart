import 'package:material_ui/material_ui.dart';

import 'summon_spacings.dart';
import 'summon_theme.dart';

class const SummonBottomBar({
  required final Widget child,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.colors.surface,
      child: Column(
        mainAxisSize: .min,
        children: [
          const Divider(height: 1),
          Padding(
            padding: SummonSpacings.barPadding,
            child: child,
          ),
        ],
      ),
    );
  }
}
