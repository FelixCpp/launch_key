import 'dart:async';

import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../design/summon_search_field.dart';
import '../../design/summon_shapes.dart';
import '../../design/summon_theme.dart';
import '../../domain_models/shortcut.dart';
import '../../feat_app_icon/presentation/app_icon.dart';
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
}) extends StatefulWidget {
  @override
  State<_Content> createState() => _ContentState();
}

class _ContentState extends State<_Content> {
  final _searchController = TextEditingController();
  var _isSearching = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openSearch() {
    setState(() => _isSearching = true);
  }

  void _closeSearch() {
    _searchController.clear();
    BlocProvider.of<DashboardBloc>(context).add(const .onFilterChanged(''));
    setState(() => _isSearching = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _DashboardAppBar(
        shortcutCount: widget.state.shortcuts.length,
        isActive: widget.state.isAppActive,
      ),
      body: _ShortcutList(shortcuts: widget.state.filteredShortcuts),
      bottomNavigationBar: _DashboardBottomBar(
        isSearching: _isSearching,
        searchController: _searchController,
        onOpenSearch: _openSearch,
        onCloseSearch: _closeSearch,
        onFilterChanged: (filter) {
          BlocProvider.of<DashboardBloc>(context)
              .add(.onFilterChanged(filter));
        },
      ),
    );
  }
}

class const _DashboardBottomBar({
  required final bool isSearching,
  required final TextEditingController searchController,
  required final VoidCallback onOpenSearch,
  required final VoidCallback onCloseSearch,
  required final ValueChanged<String> onFilterChanged,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: .min,
      children: [
        Divider(),
        Padding(
          padding: const EdgeInsets.only(left: 8.0, right: 8.0, bottom: 8.0),
          child: AnimatedSwitcher(
            duration: const .new(milliseconds: 200),
            child: isSearching
                ? CallbackShortcuts(
                    key: const ValueKey('search'),
                    bindings: {
                      const SingleActivator(LogicalKeyboardKey.escape):
                          onCloseSearch,
                    },
                    child: Row(
                      spacing: 12.0,
                      children: [
                        Expanded(
                          child: SummonSearchField(
                            controller: searchController,
                            autofocus: true,
                            hintText: 'Kürzel durchsuchen',
                            onChanged: onFilterChanged,
                          ),
                        ),
                        _BarIconButton(
                          icon: CupertinoIcons.xmark,
                          tooltip: 'Suche schließen',
                          onPressed: onCloseSearch,
                        ),
                      ],
                    ),
                  )
                : Row(
                    key: const ValueKey('actions'),
                    spacing: 12.0,
                    children: [
                      _BarIconButton(
                        icon: CupertinoIcons.search,
                        tooltip: 'Suchen',
                        onPressed: onOpenSearch,
                      ),
                      Expanded(
                        child: Row(
                          mainAxisAlignment: .end,
                          children: [
                            Flexible(
                              child: FilledButton.tonalIcon(
                                onPressed: () {
                                  BlocProvider.of<DashboardBloc>(context)
                                      .add(const .onAddShortcut());
                                },
                                label: Text('App hinzufügen'),
                                iconAlignment: .end,
                                icon: Icon(CupertinoIcons.chevron_right),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}

class const _BarIconButton({
  required final IconData icon,
  required final String tooltip,
  required final VoidCallback onPressed,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return IconButton(
      style: IconButton.styleFrom(
        backgroundColor: context.colors.surfaceContainerHigh,
        foregroundColor: context.colors.onSurfaceVariant,
      ),
      tooltip: tooltip,
      onPressed: onPressed,
      icon: Icon(icon),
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
      toolbarHeight: preferredSize.height,
      titleSpacing: 0.0,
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
      centerTitle: false,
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
      actionsPadding: EdgeInsets.symmetric(horizontal: 12.0),
      actions: [
        IconButton(
          style: IconButton.styleFrom(
            backgroundColor: isActive
                ? context.colors.primary
                : context.colors.surfaceContainerHigh,
            foregroundColor: isActive
                ? context.colors.onPrimary
                : context.colors.onSurfaceVariant,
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
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: shortcuts.length,
      itemBuilder: (context, index) {
        final shortcut = shortcuts[index];

        return ListTile(
          leading: AppIcon(path: shortcut.applicationPath),
          title: Text(
            shortcut.name,
            maxLines: 1,
            overflow: .ellipsis,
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
      spacing: 4.0,
      children: [
        for (final key in keys)
          Container(
            constraints: const BoxConstraints(minWidth: 24, minHeight: 24),
            padding: const EdgeInsets.symmetric(horizontal: 6),
            alignment: .center,
            decoration: BoxDecoration(
              borderRadius: SummonRadii.small,
              border: .all(color: context.colors.outlineVariant),
              color: context.colors.surfaceContainerHigh,
            ),
            child: Text(key, style: context.textTheme.labelMedium),
          ),
      ],
    );
  }
}
