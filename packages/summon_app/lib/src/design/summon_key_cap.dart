import 'package:material_ui/material_ui.dart';

import 'summon_shapes.dart';
import 'summon_theme.dart';

enum SummonKeyCapVariant {
  neutral,
  active,
  inactive,
}

class const SummonKeyCap({
  required final String label,
  final double size = 24,
  final SummonKeyCapVariant variant = .neutral,
  super.key,
}) extends StatelessWidget {
  static const _duration = Duration(milliseconds: 150);

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    final (background, border, foreground) = switch (variant) {
      .neutral => (
        colors.surfaceContainerHigh,
        colors.outlineVariant,
        colors.onSurface,
      ),
      .active => (
        colors.primaryContainer,
        colors.primary,
        colors.onPrimaryContainer,
      ),
      .inactive => (
        colors.surface.withValues(alpha: 0),
        colors.outline,
        colors.onSurfaceVariant,
      ),
    };

    return AnimatedContainer(
      duration: _duration,
      curve: Curves.easeOut,
      width: size,
      height: size,
      alignment: .center,
      decoration: BoxDecoration(
        borderRadius: SummonRadii.small,
        border: .all(color: border),
        color: background,
      ),
      child: AnimatedDefaultTextStyle(
        duration: _duration,
        style: context.textTheme.labelMedium!.copyWith(
          fontSize: size / 2,
          color: foreground,
          fontWeight: variant == .active ? FontWeight.w600 : null,
        ),
        child: Text(label, textAlign: .center),
      ),
    );
  }
}

class const SummonToggleKeyCap({
  required final String label,
  required final String semanticLabel,
  required final bool value,
  required final ValueChanged<bool>? onChanged,
  final String? tooltip,
  final double size = 24,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final onChanged = this.onChanged;

    final cap = Semantics(
      label: semanticLabel,
      toggled: value,
      enabled: onChanged != null,
      excludeSemantics: true,
      child: Stack(
        children: [
          SummonKeyCap(
            label: label,
            size: size,
            variant: value ? .active : .inactive,
          ),
          Positioned.fill(
            child: Material(
              type: .transparency,
              child: InkWell(
                borderRadius: SummonRadii.small,
                onTap: onChanged == null ? null : () => onChanged(!value),
              ),
            ),
          ),
        ],
      ),
    );

    if (tooltip case final message?) {
      return Tooltip(message: message, child: cap);
    }
    return cap;
  }
}
