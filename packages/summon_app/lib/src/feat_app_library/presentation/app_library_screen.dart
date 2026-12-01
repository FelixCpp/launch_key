import 'dart:async';

import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../navigation/summon_routes.dart';
import '../data/repositories/app_library_repository_impl.dart';
import '../domain/repositories/app_library_repository.dart';
import 'bloc/app_library_bloc.dart';

class const AppLibraryScreen({
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<AppLibraryRepository>(
      create: (context) {
        return AppLibraryRepositoryImpl(.new());
      },
      child: BlocProvider<AppLibraryBloc>(
        create: (context) {
          return .new(RepositoryProvider.of(context))..add(const .onRefresh());
        },
        child: BlocPresentationListener<AppLibraryBloc, AppLibraryUiEvent>(
          listener: (context, event) {
            event.when(
              onNavigateForward: (app) {
                unawaited(
                  Navigator.of(context).pushNamed(
                    SummonRoutes.recordShortcut.path,
                    arguments: app,
                  ),
                );
              },
            );
          },
          child: BlocBuilder<AppLibraryBloc, AppLibraryState>(
            builder: (context, state) {
              return _Content(state: state);
            },
          ),
        ),
      ),
    );
  }
}

class const _Content({
  required final AppLibraryState state,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
