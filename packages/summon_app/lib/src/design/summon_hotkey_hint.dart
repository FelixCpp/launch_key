import 'package:material_ui/material_ui.dart';

import 'summon_shapes.dart';
import 'summon_spacings.dart';
import 'summon_theme.dart';

/// Keycap-Badge für einen Tastaturbefehl, z.B. `⌘F`.
///
/// Dezent gehalten, weil der Hinweis neben einem Label oder in einem
/// Eingabefeld steht und nicht mit ihm konkurrieren soll.
class const SummonHotkeyHint({
  required final String keys,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: SummonSpacings.xs,
        vertical: SummonSpacings.xxs,
      ),
      decoration: BoxDecoration(
        color: context.colors.surfaceContainerLowest,
        borderRadius: SummonRadii.small,
        border: .all(color: context.colors.outline),
      ),
      child: Text(
        keys,
        style: context.textTheme.labelSmall?.copyWith(
          color: context.colors.onSurfaceVariant,
        ),
      ),
    );
  }
}
