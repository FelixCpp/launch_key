import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'bloc/menu_bar_bloc.dart';

class const PanelNavigationReset({
  super.key,
  required final GlobalKey<NavigatorState> navigatorKey,
  required final Widget child,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      lazy: false,
      create: (context) {
        return MenuBarBloc(RepositoryProvider.of(context))
          ..add(const .onSetup());
      },
      child: BlocPresentationListener<MenuBarBloc, MenuBarUiEvent>(
        listener: (context, event) {
          event.when(
            onPanelVisible: () {},
            onPanelHidden: () {
              // navigatorKey.currentState?.popUntil((route) => route.isFirst);
            },
          );
        },
        child: child,
      ),
    );
  }
}
