import 'package:material_ui/material_ui.dart';

import 'summon_spacings.dart';
import 'summon_theme.dart';

class const SummonStepIndicator({
  required final int current,
  required final int total,
  super.key,
}) extends StatelessWidget {
  static const _barSize = Size(20, 5);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: .min,
      children: [
        Text(
          '$current von $total',
          style: context.textTheme.labelSmall?.copyWith(
            color: context.colors.onSurfaceVariant,
          ),
        ),
        const SizedBox(width: SummonSpacings.m),
        for (var step = 1; step <= total; step++) ...[
          if (step > 1) const SizedBox(width: SummonSpacings.xs),
          Container(
            width: _barSize.width,
            height: _barSize.height,
            decoration: BoxDecoration(
              color: step <= current
                  ? context.colors.primary
                  : context.colors.surfaceContainerHighest,
              borderRadius: .circular(_barSize.height / 2),
            ),
          ),
        ],
      ],
    );
  }
}
