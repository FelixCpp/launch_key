import 'dart:async';

import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../design/summon_back_button.dart';
import '../../design/summon_search_bottom_bar.dart';
import '../../design/summon_spacings.dart';
import '../../design/summon_step_indicator.dart';
import '../../feat_app_icon/presentation/app_icon.dart';
import '../../navigation/summon_routes.dart';
import '../data/repositories/app_library_repository_impl.dart';
import '../domain/models/installed_app.dart';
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
    return Scaffold(
      appBar: _AppLibraryAppBar(),
      body: _InstalledAppsList(installedApps: state.filteredApps),
      bottomNavigationBar: SummonSearchBottomBar(
        searchHint: 'Apps durchsuchen',
        onFilterChanged: (filter) {
          BlocProvider.of<AppLibraryBloc>(context)
              .add(.onFilterChanged(filter));
        },
        onSubmitted: (_) {
          BlocProvider.of<AppLibraryBloc>(context)
              .add(const .onFilterSubmitted());
        },
        leading: [
          IconButton(
            tooltip: 'Im Finder wählen…',
            icon: const Icon(CupertinoIcons.folder),
            onPressed: () {
              BlocProvider.of<AppLibraryBloc>(context)
                  .add(const .onPickFromFiles());
            },
          ),
        ],
      ),
    );
  }
}

class const _AppLibraryAppBar()
    extends StatelessWidget
    implements PreferredSizeWidget {
  @override
  Size get preferredSize => .fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: const SummonBackButton(),
      title: Text('App hinzufügen'),
      actions: const [SummonStepIndicator(current: 1, total: 2)],
    );
  }
}

class const _InstalledAppsList({
  required final List<InstalledApp> installedApps,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: SummonSpacings.listPadding,
      itemCount: installedApps.length,
      itemBuilder: (context, index) {
        final installedApp = installedApps[index];

        return ListTile(
          leading: AppIcon(path: installedApp.path),
          title: Text(
            installedApp.name,
            overflow: .ellipsis,
            maxLines: 1,
          ),
          trailing: const Icon(CupertinoIcons.chevron_right, size: 16),
          onTap: () {
            BlocProvider.of<AppLibraryBloc>(context)
                .add(.onAppClicked(installedApp));
          },
        );
      },
    );
  }
}
