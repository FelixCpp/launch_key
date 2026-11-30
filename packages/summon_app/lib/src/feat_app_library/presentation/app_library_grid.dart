import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../data/repositories/app_library_repository_impl.dart';
import '../domain/models/installed_app.dart';
import '../domain/repositories/app_library_repository.dart';
import 'bloc/app_library_bloc.dart';
import 'widgets/app_icon_image.dart';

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
    final repository = RepositoryProvider.of<AppLibraryRepository>(context);
    final colorScheme = ColorScheme.of(context);
    final sizePx = (_iconSize * MediaQuery.devicePixelRatioOf(context)).round();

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
              Image(
                image: AppIconImage(
                  path: app.path,
                  sizePx: sizePx,
                  loader: repository.fetchAppIcon,
                ),
                width: _iconSize,
                height: _iconSize,
                gaplessPlayback: true,
                errorBuilder: (_, _, _) {
                  return const Icon(Icons.apps, size: _iconSize);
                },
              ),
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
