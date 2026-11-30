import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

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

class const _Content({
  required final DashboardState state,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          unawaited(
            Navigator.of(context).pushNamed(SummonRoutes.addShortcut.path),
          );
        },
        child: Icon(CupertinoIcons.add),
      ),
      body: ListView.builder(
        itemCount: state.shortcuts.length,
        itemBuilder: (context, index) {
          final shortcut = state.shortcuts.elementAt(index);
          return _ShortcutRow(shortcut: shortcut);
        },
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
        leading: AppIcon(path: shortcut.applicationPath),
        title: Text(shortcut.name),
        subtitle: Text(shortcut.applicationPath),
        trailing: Switch(
          value: shortcut.isActive,
          onChanged: (_) {
            BlocProvider.of<DashboardBloc>(context).add(.onToggle(shortcut));
          },
        ),
      ),
    );
  }
}
