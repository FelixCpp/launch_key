import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../domain/repositories/menu_bar_repository.dart';

/// Setzt die Navigation auf das Dashboard zurück, sobald das Panel ausgeblendet wird.
///
/// In der Menüleiste bleibt kein Fenster stehen: Klickt der Nutzer mitten im Flow
/// „App wählen → Shortcut aufnehmen“ nach draußen, soll beim nächsten Öffnen wieder das
/// Dashboard erscheinen. Nebenbei beendet das den Aufnahmemodus, der die globalen Hotkeys
/// solange abmeldet.
class const PanelNavigationReset({
  super.key,
  required final GlobalKey<NavigatorState> navigatorKey,
  required final Widget child,
}) extends StatefulWidget {
  @override
  State<PanelNavigationReset> createState() => _PanelNavigationResetState();
}

class _PanelNavigationResetState extends State<PanelNavigationReset> {
  StreamSubscription<bool>? _subscription;

  @override
  void initState() {
    super.initState();
    _subscription = RepositoryProvider.of<MenuBarRepository>(context)
        .observePanelVisibility()
        .listen(_onPanelVisibilityChanged);
  }

  @override
  void dispose() {
    unawaited(_subscription?.cancel());
    super.dispose();
  }

  void _onPanelVisibilityChanged(bool isVisible) {
    if (isVisible) {
      return;
    }

    widget.navigatorKey.currentState?.popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
