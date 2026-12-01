import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../design/summon_theme.dart';
import '../../feat_app_icon/presentation/app_icon.dart';
import '../domain/models/installed_app.dart';
import 'bloc/app_library_bloc.dart';

class const AppLibraryList({
  super.key,
  required final List<InstalledApp> apps,
  required final InstalledApp? selectedApp,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: apps.length,
      itemBuilder: (context, index) {
        final app = apps[index];

        return _AppRow(
          app: app,
          isSelected: app == selectedApp,
          // TODO(Felix): Add check if app already has shortcut
          isAvailable: true,
        );
      },
    );
  }
}

class const _AppRow({
  required final InstalledApp app,
  required final bool isSelected,
  required final bool isAvailable,
}) extends StatelessWidget {
  static const _iconSize = 40.0;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      selected: isSelected,
      selectedTileColor: context.colors.primaryContainer,
      enabled: isAvailable,
      selectedColor: context.colors.onPrimaryContainer,
      leading: AppIcon(path: app.path, size: _iconSize),
      title: Text(app.name),
      trailing: isSelected ? const Icon(CupertinoIcons.check_mark) : null,
      onTap: () {
        BlocProvider.of<AppLibraryBloc>(context).add(.onAppClicked(app));
      },
    );
  }
}
