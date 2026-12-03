import 'dart:async';

import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../design/summon_animated_reveal.dart';
import '../../design/summon_key_cap.dart';
import '../../design/summon_search_bottom_bar.dart';
import '../../design/summon_shapes.dart';
import '../../design/summon_spacings.dart';
import '../../design/summon_theme.dart';
import '../../domain_models/shortcut.dart';
import '../../feat_app_icon/presentation/app_icon.dart';
import '../../feat_shortcut_conflicts/domain/models/shortcut_conflict.dart';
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
        isAccessibilityTrusted: state.conflicts.isAccessibilityTrusted,
      ),
      body: _ShortcutList(
        shortcuts: state.filteredShortcuts,
        duplicates: state.duplicates,
        applicationStatus: state.applicationStatus,
        conflicts: state.conflicts,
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
  required final bool isAccessibilityTrusted,
}) extends StatelessWidget implements PreferredSizeWidget {
  @override
  Size get preferredSize => .fromHeight(kToolbarHeight);

  String get captionText {
    if (!isActive) {
      return "pausiert · kürzel werden ignoriert";
    }

    if (!isAccessibilityTrusted) {
      return "Kein Zugriff · Kürzel sind aus";
    }

    return "${shortcutCount} kürzel aktiv · hört global";
  }

  String? get tooltipText {
    if (isActive) {
      return "Kürzel pausieren";
    }

    if (!isAccessibilityTrusted) {
      return null;
    }

    return "Kürzel aktivieren";
  }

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
            captionText,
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
          tooltip: tooltipText,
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
  required final ShortcutDuplicateMap duplicates,
  required final ApplicationStatusMap applicationStatus,
  required final ShortcutConflictReport conflicts,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final showAccessibilityHint = !conflicts.isAccessibilityTrusted;
    final offset = showAccessibilityHint ? 1 : 0;

    return ListView.builder(
      padding: SummonSpacings.listPadding,
      itemCount: shortcuts.length + offset,
      itemBuilder: (context, index) {
        if (showAccessibilityHint && index == 0) {
          return _AccessibilityHint(
            onRequest: () {
              BlocProvider.of<DashboardBloc>(context)
                  .add(const .onRequestAccessibility());
            },
          );
        }

        final shortcut = shortcuts[index - offset];
        final status = applicationStatus.of(shortcut);
        final shortcutDuplicates = duplicates.of(shortcut);
        final shortcutConflicts = conflicts.conflicts.of(shortcut);

        return ListTile(
          leading: AppIcon(path: shortcut.applicationPath),
          // Der Hinweis steht im Titel statt im `subtitle`-Slot: ListTile
          // wechselt bei einem Untertitel das Layout, so dagegen bleibt der
          // Titel zentriert und die Zeile wächst beim Einblenden weich mit.
          title: Column(
            mainAxisSize: .min,
            crossAxisAlignment: .start,
            children: [
              Text(
                shortcut.name,
                maxLines: 1,
                overflow: .ellipsis,
              ),
              SummonAnimatedReveal(
                child: switch (status) {
                  null when shortcutDuplicates.isNotEmpty => _DuplicateHint(
                    key: const ValueKey('duplicate'),
                    duplicates: shortcutDuplicates,
                  ),
                  null when shortcutConflicts.isNotEmpty => _ConflictHint(
                    key: const ValueKey('conflict'),
                    conflicts: shortcutConflicts,
                  ),
                  null => null,
                  final status => _ApplicationStatusHint(
                    key: ValueKey(status.runtimeType),
                    status: status,
                    onDismiss: () {
                      BlocProvider.of<DashboardBloc>(context)
                          .add(.onDismissRelocation(shortcut));
                    },
                  ),
                },
              ),
            ],
          ),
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
  super.key,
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

class const _DuplicateHint({
  super.key,
  required final List<Shortcut> duplicates,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final names = duplicates.map((shortcut) => '„${shortcut.name}“');
    final text = duplicates.length == 1
        ? 'Gleiches Kürzel wie ${names.single} · nur eines löst aus'
        : 'Gleiches Kürzel wie ${duplicates.length} andere · nur eines löst aus';

    return Tooltip(
      message: [
        'Dieselbe Kombination ist mehrfach in Summon vergeben:',
        ...names,
      ].join('\n'),
      child: Text(
        text,
        maxLines: 1,
        overflow: .ellipsis,
        style: context.textTheme.bodySmall?.copyWith(
          color: context.colors.error,
        ),
      ),
    );
  }
}

class const _ConflictHint({
  super.key,
  required final List<ShortcutConflict> conflicts,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final sources = {for (final conflict in conflicts) conflict.sourceName};
    final text = sources.length == 1
        ? 'Konflikt mit ${sources.single} · ${conflicts.first.action}'
        : 'Konflikt mit ${sources.length} Apps · ${sources.take(3).join(', ')}'
              '${sources.length > 3 ? ' …' : ''}';

    return Tooltip(
      message: [
        for (final conflict in conflicts)
          '${conflict.sourceName}: ${conflict.action}',
      ].join('\n'),
      child: Text(
        text,
        maxLines: 1,
        overflow: .ellipsis,
        style: context.textTheme.bodySmall?.copyWith(
          color: context.colorsExt.warning,
        ),
      ),
    );
  }
}

class const _AccessibilityHint({
  required final VoidCallback onRequest,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      color: context.colorsExt.warningContainer,
      shape: RoundedRectangleBorder(
        borderRadius: SummonRadii.large,
        side: BorderSide(color: context.colorsExt.warning),
      ),
      child: Padding(
        padding: SummonSpacings.cardPadding,
        child: Row(
          crossAxisAlignment: .start,
          spacing: SummonSpacings.m,
          children: [
            Icon(
              CupertinoIcons.exclamationmark_triangle,
              color: context.colorsExt.warning,
            ),
            Flexible(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    "Bedienungshilfen-Zugriff fehlt",
                    style: context.textTheme.titleMedium,
                  ),
                  Text(
                    "Ohne ihn reagiert kein Kürzel. Der Zugriff wurde entfernt oder noch nicht erteilt.",
                  ),
                  const SizedBox(height: SummonSpacings.m),
                  FilledButton(
                    onPressed: () {
                      BlocProvider.of<DashboardBloc>(context)
                          .add(const .onRequestAccessibility());
                    },
                    child: Text("Zugriff erteilen"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
