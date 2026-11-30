import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../design/summon_hotkey_hint.dart';
import '../../design/summon_search_field.dart';
import '../../design/summon_shapes.dart';
import '../../design/summon_theme.dart';
import '../../domain_models/shortcut.dart';
import '../../domain_models/shortcut_key.dart';
import '../../feat_app_icon/presentation/app_icon.dart';
import '../../navigation/summon_routes.dart';
import '../data/datasources/local_dashboard_datasource.dart';
import '../data/repositories/dashboard_repository_impl.dart';
import '../domain/repositories/dashboard_repository.dart';
import 'bloc/dashboard_bloc.dart';
import 'dashboard_bottom_bar.dart';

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
          return DashboardBloc(RepositoryProvider.of(context))
            ..add(const .onSetup());
        },
        child: BlocBuilder<DashboardBloc, DashboardState>(
          builder: (context, state) {
            return _Content(state: state);
          },
        ),
      ),
    );
  }
}

void _openAppLibrary(BuildContext context) {
  unawaited(Navigator.of(context).pushNamed(SummonRoutes.appLibrary.path));
}

class const _Content({
  required final DashboardState state,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: DashboardBottomBar(
        onAddApp: () => _openAppLibrary(context),
        onOpenSettings: () {},
        onCloseApp: () {
          BlocProvider.of<DashboardBloc>(context).add(const .onClose());
        },
      ),
      body: Column(
        children: [
          SummonSearchField(
            hintText: 'Apps oder Kürzel suchen',
            trailing: const SummonHotkeyHint(keys: '\u2318F'),
          ),
          Row(
            children: [
              Expanded(
                child: Text(
                  "KÜRZEL",
                  style: context.textTheme.titleMedium?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                  overflow: .ellipsis,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: Text("Alle bearbeiten"),
              ),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemCount: state.shortcuts.length,
              itemBuilder: (context, index) {
                final shortcut = state.shortcuts.elementAt(index);
                return _ShortcutRow(shortcut: shortcut);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class const _ShortcutRow({
  required final Shortcut shortcut,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(shortcut.id),
      onDismissed: (direction) {
        if (direction == .endToStart) {
          BlocProvider.of<DashboardBloc>(context).add(.onRemove(shortcut));
        }
      },
      child: ListTile(
        leading: AppIcon(
          path: shortcut.applicationPath,
          size: 42,
        ),
        title: Text(shortcut.name),
        subtitle: Text(shortcut.applicationPath),
        trailing: _ShortcutKeys(shortcutKey: shortcut.key),
      ),
    );
  }
}

class const _ShortcutKeys({
  required final ShortcutKey shortcutKey,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 8.0,
      mainAxisSize: .min,
      children: [
        for (final ch in shortcutKey.label.codeUnits)
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: context.colors.surfaceContainer,
              borderRadius: SummonRadii.small,
              border: .all(color: context.colors.outline, width: 2.0),
            ),
            alignment: .center,
            child: Text(.fromCharCode(ch)),
          ),
      ],
    );
  }
}

extension on ShortcutKey {
  String get label {
    return [
      if (isCtrl) '⌃',
      if (isOption) '⌥',
      if (isShift) '⇧',
      if (isCmd) '⌘',
      letter,
    ].join();
  }
}
