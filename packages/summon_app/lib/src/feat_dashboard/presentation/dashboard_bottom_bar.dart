import 'package:flutter/cupertino.dart';
import 'package:material_ui/material_ui.dart';

import '../../design/summon_hotkey_hint.dart';
import '../../design/summon_theme.dart';

class const DashboardBottomBar({
  super.key,
  required final VoidCallback onAddApp,
  required final VoidCallback onOpenSettings,
  required final VoidCallback onCloseApp,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.colors.surface,
        border: Border(top: BorderSide(color: context.colors.outlineVariant)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            spacing: 12,
            children: [
              Expanded(
                child: _AddAppButton(onPressed: onAddApp),
              ),
              _BarIconButton(
                icon: CupertinoIcons.settings,
                tooltip: 'Einstellungen',
                onPressed: onOpenSettings,
              ),
              _BarIconButton(
                icon: CupertinoIcons.power,
                tooltip: 'Summon beenden',
                onPressed: onCloseApp,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class const _AddAppButton({
  required final VoidCallback onPressed,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FilledButton.tonal(
      style: FilledButton.styleFrom(visualDensity: .standard),
      onPressed: onPressed,
      child: const Row(
        spacing: 12,
        children: [
          Icon(CupertinoIcons.add),
          Expanded(
            child: Text(
              'App hinzufügen',
              maxLines: 1,
              overflow: .ellipsis,
            ),
          ),
          SummonHotkeyHint(keys: '⌘N'),
        ],
      ),
    );
  }
}

/// Icon-Button der Leiste: neutrale Fläche, damit er neben dem tonalen
/// Button nicht untergeht, plus Label für Tooltip und Screenreader.
class const _BarIconButton({
  required final IconData icon,
  required final String tooltip,
  required final VoidCallback onPressed,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return IconButton(
      style: IconButton.styleFrom(
        backgroundColor: context.colors.surfaceContainer,
      ),
      tooltip: tooltip,
      onPressed: onPressed,
      icon: Icon(icon),
    );
  }
}
