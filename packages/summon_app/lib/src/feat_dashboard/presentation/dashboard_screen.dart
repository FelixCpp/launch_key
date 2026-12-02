import 'dart:async';

import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../design/summon_key_cap.dart';
import '../../design/summon_search_bottom_bar.dart';
import '../../design/summon_shapes.dart';
import '../../design/summon_spacings.dart';
import '../../design/summon_theme.dart';
import '../../domain_models/shortcut.dart';
import '../../feat_app_icon/presentation/app_icon.dart';
import '../../feat_shortcut_validation/domain/models/application_status.dart';
import '../../navigation/summon_routes.dart';
import '../data/datasources/local_dashboard_datasource.dart';
import '../data/repositories/dashboard_repository_impl.dart';
import '../domain/repositories/dashboard_repository.dart';
import 'bloc/dashboard_bloc.dart';

class const DashboardScreen({super.key}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<DashboardRepository>(
      create: (context) {
        return DashboardRepositoryImpl(
          LocalDashboardDatasource(
            RepositoryProvider.of(context),
          ),
        );
      },
      child: BlocProvider(
        create: (context) {
          return DashboardBloc(
            RepositoryProvider.of(context),
            RepositoryProvider.of(context),
            RepositoryProvider.of(context),
            RepositoryProvider.of(context),
          )..add(const .onSetup());
        },
        child: BlocPresentationListener<DashboardBloc, DashboardUiEvent>(
          listener: (context, event) {
            event.when(
              onNavigateToAppLibrary: () {
                unawaited(
                  Navigator.of(context).pushNamed(
                    SummonRoutes.appLibrary.path,
                  ),
                );
              },
            );
          },
          child: BlocBuilder<DashboardBloc, DashboardState>(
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
  required final DashboardState state,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _DashboardAppBar(
        shortcutCount: state.shortcuts.length,
        isActive: state.isAppActive,
      ),
      body: _ShortcutList(
        shortcuts: state.filteredShortcuts,
        applicationStatus: state.applicationStatus,
      ),
      bottomNavigationBar: SummonSearchBottomBar(
        searchHint: 'Kürzel durchsuchen',
        onFilterChanged: (filter) {
          BlocProvider.of<DashboardBloc>(context).add(.onFilterChanged(filter));
        },
        trailing: [
          FilledButton.tonalIcon(
            onPressed: () {
              BlocProvider.of<DashboardBloc>(context)
                  .add(const .onAddShortcut());
            },
            label: Text('App hinzufügen'),
            iconAlignment: .end,
            icon: Icon(CupertinoIcons.chevron_right),
          ),
        ],
      ),
    );
  }
}

class const _DashboardAppBar({
  required final int shortcutCount,
  required final bool isActive,
}) extends StatelessWidget implements PreferredSizeWidget {
  @override
  Size get preferredSize => .fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: Center(
        child: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            borderRadius: SummonRadii.medium,
            color: context.colors.primary,
          ),
          child: Icon(
            CupertinoIcons.arrow_up_right_square,
            color: context.colors.onPrimary,
            size: 24,
          ),
        ),
      ),
      title: Column(
        crossAxisAlignment: .start,
        children: [
          Text(
            "Summon",
            style: context.textTheme.titleMedium,
          ),
          Text(
            isActive
                ? "${shortcutCount} kürzel aktiv · hört global"
                : "pausiert · kürzel werden ignoriert",
            style: context.textTheme.bodySmall?.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          style: IconButton.styleFrom(
            minimumSize: const Size.square(28),
            fixedSize: const Size.square(28),
            padding: EdgeInsets.zero,
            iconSize: 16,
            backgroundColor: isActive
                ? Colors.transparent
                : context.colors.errorContainer,
            foregroundColor: isActive
                ? context.colors.onSurfaceVariant
                : context.colors.onErrorContainer,
          ),
          tooltip: isActive ? 'Kürzel pausieren' : 'Kürzel aktivieren',
          onPressed: () {
            BlocProvider.of<DashboardBloc>(context).add(const .onToggle());
          },
          icon: Icon(CupertinoIcons.power),
        ),
      ],
    );
  }
}

class const _ShortcutList({
  required final List<Shortcut> shortcuts,
  required final ApplicationStatusMap applicationStatus,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: SummonSpacings.listPadding,
      itemCount: shortcuts.length,
      itemBuilder: (context, index) {
        final shortcut = shortcuts[index];
        final status = applicationStatus.of(shortcut);

        return ListTile(
          leading: AppIcon(path: shortcut.applicationPath),
          title: Text(
            shortcut.name,
            maxLines: 1,
            overflow: .ellipsis,
          ),
          subtitle: switch (status) {
            null => null,
            final status => _ApplicationStatusHint(
              status: status,
              onDismiss: () {
                BlocProvider.of<DashboardBloc>(context)
                    .add(.onDismissRelocation(shortcut));
              },
            ),
          },
          trailing: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 160),
            child: FittedBox(
              fit: .scaleDown,
              alignment: .centerRight,
              child: _KeyCombo(keys: shortcut.key.displayCodes),
            ),
          ),
        );
      },
    );
  }
}

class const _KeyCombo({
  required final List<String> keys,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: .min,
      spacing: SummonSpacings.xs,
      children: [
        for (final key in keys) SummonKeyCap(label: key),
      ],
    );
  }
}

class const _ApplicationStatusHint({
  required final ApplicationStatus status,
  required final VoidCallback onDismiss,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final style = context.textTheme.bodySmall;

    return status.when(
      missing: () {
        return Text(
          'App nicht gefunden · Kürzel funktioniert nicht',
          maxLines: 1,
          overflow: .ellipsis,
          style: style?.copyWith(color: context.colors.error),
        );
      },
      relocated: (newPath) {
        return Row(
          spacing: SummonSpacings.xs,
          children: [
            Flexible(
              child: Tooltip(
                message: newPath,
                child: Text(
                  'App verschoben · neu verknüpft mit $newPath',
                  maxLines: 1,
                  overflow: .ellipsis,
                  style: style?.copyWith(color: context.colors.primary),
                ),
              ),
            ),
            IconButton(
              style: IconButton.styleFrom(
                minimumSize: const Size.square(20),
                fixedSize: const Size.square(20),
                padding: EdgeInsets.zero,
                iconSize: 12,
              ),
              tooltip: 'Hinweis ausblenden',
              onPressed: onDismiss,
              icon: Icon(CupertinoIcons.xmark),
            ),
          ],
        );
      },
    );
  }
}
