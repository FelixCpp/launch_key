import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../feat_app_icon/presentation/app_icon.dart';
import '../domain/models/installed_app.dart';
import 'bloc/app_library_bloc.dart';

class const AppLibraryList({
  super.key,
  required final List<InstalledApp> apps,
  required final String? selectedPath,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: apps.length,
      itemBuilder: (context, index) {
        final app = apps[index];

        return _AppRow(
          app: app,
          isSelected: app.path == selectedPath,
        );
      },
    );
  }
}

class const _AppRow({
  required final InstalledApp app,
  required final bool isSelected,
}) extends StatelessWidget {
  static const _iconSize = 40.0;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      selected: isSelected,
      leading: AppIcon(path: app.path, size: _iconSize),
      title: Text(app.name),
      subtitle: Text(app.path, maxLines: 1, overflow: .ellipsis),
      trailing: isSelected ? const Icon(CupertinoIcons.check_mark) : null,
      onTap: () {
        BlocProvider.of<AppLibraryBloc>(context).add(.onAppClicked(app));
      },
    );
  }
}
