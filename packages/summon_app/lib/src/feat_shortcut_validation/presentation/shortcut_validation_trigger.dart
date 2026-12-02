import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'bloc/shortcut_validation_bloc.dart';

class const ShortcutValidationTrigger({
  super.key,
  required final Widget child,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      lazy: false,
      create: (context) {
        return ShortcutValidationBloc(
          RepositoryProvider.of(context),
          RepositoryProvider.of(context),
        )..add(const .onSetup());
      },
      child: child,
    );
  }
}
