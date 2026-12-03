import 'package:material_ui/material_ui.dart';

/// Blendet [child] ein und aus: Höhe und Deckkraft werden animiert, sodass
/// nachfolgender Inhalt weich nachrückt. `null` heißt "nichts anzeigen".
///
/// Ein Wechsel zwischen zwei Inhalten wird überblendet, sobald sich Typ oder
/// [Key] des neuen [child] unterscheiden.
class const SummonAnimatedReveal({
  super.key,
  required final Widget? child,
  final Duration duration = const Duration(milliseconds: 240),
}) extends StatelessWidget {
  static const _emptyKey = ValueKey('summon-animated-reveal-empty');

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: duration,
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeInCubic,
      transitionBuilder: (child, animation) {
        return SizeTransition(
          sizeFactor: animation,
          alignment: Alignment.topCenter,
          child: FadeTransition(opacity: animation, child: child),
        );
      },
      layoutBuilder: (current, previous) {
        return Stack(
          alignment: AlignmentDirectional.topStart,
          children: [...previous, ?current],
        );
      },
      child: child ?? const SizedBox.shrink(key: _emptyKey),
    );
  }
}
