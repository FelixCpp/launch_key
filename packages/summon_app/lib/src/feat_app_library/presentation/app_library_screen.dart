import 'dart:async';

import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../design/summon_search_field.dart';
import '../../navigation/summon_routes.dart';
import '../data/repositories/app_library_repository_impl.dart';
import '../domain/repositories/app_library_repository.dart';
import 'app_library_list.dart';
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
    final textTheme = TextTheme.of(context);
    final apps = state.filteredApps;

    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            Text('App hinzufügen', style: textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text(
              'Wähle eine installierte App, die du per Tastenkürzel öffnen '
              'willst.',
              style: textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            SummonSearchField(
              autofocus: true,
              hintText: 'Programme durchsuchen',
              onChanged: (filter) {
                BlocProvider.of<AppLibraryBloc>(context)
                    .add(.onFilterChanged(filter));
              },
            ),
            const SizedBox(height: 16),
            Expanded(
              child: apps.isEmpty
                  ? const _EmptyPlaceholder()
                  : AppLibraryList(
                      apps: apps,
                      selectedApp: state.selectedApp,
                    ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _Actions(state: state),
    );
  }
}

class const _Actions({
  required final AppLibraryState state,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: .spaceBetween,
        children: [
          TextButton.icon(
            icon: const Icon(CupertinoIcons.folder),
            label: const Text('Aus Dateien wählen'),
            onPressed: () {
              BlocProvider.of<AppLibraryBloc>(context)
                  .add(const .onPickFromFiles());
            },
          ),
          FilledButton(
            onPressed: state.selectedApp == null
                ? null
                : () {
                    BlocProvider.of<AppLibraryBloc>(context).add(.onConfirm());
                  },
            child: const Text('Weiter'),
          ),
        ],
      ),
    );
  }
}

class const _EmptyPlaceholder() extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Keine Programme gefunden.',
        style: TextTheme.of(context).bodyMedium,
      ),
    );
  }
}
