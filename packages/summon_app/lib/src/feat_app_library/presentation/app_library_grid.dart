import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../feat_app_icon/presentation/app_icon.dart';
import '../data/repositories/app_library_repository_impl.dart';
import '../domain/models/installed_app.dart';
import '../domain/repositories/app_library_repository.dart';
import 'bloc/app_library_bloc.dart';

class const AppLibraryGrid({
  super.key,
  required final ValueChanged<InstalledApp> onAppTapped,
  final String? selectedPath,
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
        child: BlocBuilder<AppLibraryBloc, AppLibraryState>(
          builder: (context, state) {
            return _Content(
              state: state,
              selectedPath: selectedPath,
              onAppTapped: onAppTapped,
            );
          },
        ),
      ),
    );
  }
}

class const _Content({
  required final AppLibraryState state,
  required final String? selectedPath,
  required final ValueChanged<InstalledApp> onAppTapped,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 110,
      ),
      itemCount: state.installedApps.length,
      itemBuilder: (context, index) {
        final app = state.installedApps[index];

        return _AppTile(
          app: app,
          isSelected: app.path == selectedPath,
          onTap: () {
            onAppTapped(app);
          },
        );
      },
    );
  }
}

class const _AppTile({
  required final InstalledApp app,
  required final bool isSelected,
  required final VoidCallback onTap,
}) extends StatelessWidget {
  static const _iconSize = 64.0;

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.of(context);

    return Card.filled(
      clipBehavior: .antiAlias,
      color: isSelected ? colorScheme.primaryContainer : null,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: isSelected
            ? BorderSide(color: colorScheme.primary, width: 2)
            : BorderSide.none,
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: .spaceBetween,
            children: [
              const SizedBox.shrink(),
              AppIcon(path: app.path, size: _iconSize),
              Flexible(
                child: Text(
                  app.name,
                  overflow: .ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
