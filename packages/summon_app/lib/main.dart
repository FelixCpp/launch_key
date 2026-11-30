import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'src/data_database/summon_database.dart';
import 'src/design/summon_theme.dart';
import 'src/feat_app_icon/data/datasources/platform_app_icon_datasource.dart';
import 'src/feat_app_icon/data/repositories/app_icon_repository_impl.dart';
import 'src/feat_app_icon/domain/repositories/app_icon_repository.dart';
import 'src/feat_record_shortcut/presentation/record_shortcut_screen.dart';
import 'src/feat_app_library/domain/models/installed_app.dart';
import 'src/feat_app_library/presentation/app_library_screen.dart';
import 'src/feat_dashboard/presentation/dashboard_screen.dart';
import 'src/feat_shortcut_sync/data/datasources/local_shortcut_sync_datasource.dart';
import 'src/feat_shortcut_sync/data/datasources/platform_shortcut_sync_datasource.dart';
import 'src/feat_shortcut_sync/data/repositories/shortcut_sync_repository_impl.dart';
import 'src/feat_shortcut_sync/domain/repositories/shortcut_sync_repository.dart';
import 'src/navigation/summon_routes.dart';

void main() {
  runApp(const _SummonApp());
}

class const _SummonApp() extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(
          create: (context) {
            return SummonDatabase.open();
          },
          dispose: (database) => database.close(),
        ),
        RepositoryProvider<ShortcutSyncRepository>(
          lazy: false,
          create: (context) {
            return ShortcutSyncRepositoryImpl(
              LocalShortcutSyncDatasource(RepositoryProvider.of(context)),
              PlatformShortcutSyncDatasource(),
            )..startSync();
          },
          dispose: (repository) => repository.close(),
        ),
        RepositoryProvider<AppIconRepository>(
          create: (context) {
            return AppIconRepositoryImpl(PlatformAppIconDatasource());
          },
        ),
      ],
      child: MaterialApp(
        title: 'Summon',
        debugShowCheckedModeBanner: false,
        theme: SummonTheme.light,
        darkTheme: SummonTheme.dark,
        onGenerateRoute: (settings) {
          if (settings.name == SummonRoutes.dashboard.path) {
            return MaterialPageRoute(
              settings: settings,
              builder: (context) {
                return const DashboardScreen();
              },
            );
          }

          if (settings.name == SummonRoutes.appLibrary.path) {
            return MaterialPageRoute(
              settings: settings,
              builder: (context) {
                return const AppLibraryScreen();
              },
            );
          }

          if (settings.name == SummonRoutes.recordShortcut.path) {
            final app = settings.arguments! as InstalledApp;

            return MaterialPageRoute(
              settings: settings,
              builder: (context) {
                return RecordShortcutScreen(
                  applicationName: app.name,
                  applicationPath: app.path,
                );
              },
            );
          }

          return null;
        },
      ),
    );
  }
}
