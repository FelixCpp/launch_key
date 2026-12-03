import 'package:file/file.dart';
import 'package:file/local.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'src/data_database/summon_database.dart';
import 'src/design/summon_theme.dart';
import 'src/feat_app_activity/data/datasources/local_app_activity_datasource.dart';
import 'src/feat_app_activity/data/datasources/platform_app_activity_datasource.dart';
import 'src/feat_app_activity/data/repositories/app_activity_repository_impl.dart';
import 'src/feat_app_activity/domain/repositories/app_activity_repository.dart';
import 'src/feat_app_icon/data/datasources/platform_app_icon_datasource.dart';
import 'src/feat_app_icon/data/repositories/app_icon_repository_impl.dart';
import 'src/feat_app_icon/domain/repositories/app_icon_repository.dart';
import 'src/feat_menu_bar/data/datasources/platform_menu_bar_datasource.dart';
import 'src/feat_menu_bar/data/repositories/menu_bar_repository_impl.dart';
import 'src/feat_menu_bar/domain/repositories/menu_bar_repository.dart';
import 'src/feat_menu_bar/presentation/panel_navigation_reset.dart';
import 'src/feat_record_shortcut/presentation/record_shortcut_screen.dart';
import 'src/feat_app_library/domain/models/installed_app.dart';
import 'src/feat_app_library/presentation/app_library_screen.dart';
import 'src/feat_dashboard/presentation/dashboard_screen.dart';
import 'src/feat_shortcut_conflicts/data/datasources/platform_shortcut_conflicts_datasource.dart';
import 'src/feat_shortcut_conflicts/data/repositories/shortcut_conflicts_repository_impl.dart';
import 'src/feat_shortcut_conflicts/domain/repositories/shortcut_conflicts_repository.dart';
import 'src/feat_shortcut_sync/data/datasources/local_shortcut_sync_datasource.dart';
import 'src/feat_shortcut_sync/data/datasources/platform_shortcut_sync_datasource.dart';
import 'src/feat_shortcut_sync/data/repositories/shortcut_sync_repository_impl.dart';
import 'src/feat_shortcut_sync/domain/repositories/shortcut_sync_repository.dart';
import 'src/feat_shortcut_validation/data/datasources/local_shortcut_validation_datasource.dart';
import 'src/feat_shortcut_validation/data/datasources/platform_shortcut_validation_datasource.dart';
import 'src/feat_shortcut_validation/data/repositories/shortcut_validation_repository_impl.dart';
import 'src/feat_shortcut_validation/domain/repositories/shortcut_validation_repository.dart';
import 'src/feat_shortcut_validation/presentation/shortcut_validation_trigger.dart';
import 'src/navigation/summon_routes.dart';

void main() {
  runApp(const _SummonApp());
}

class const _SummonApp() extends StatefulWidget {
  @override
  State<_SummonApp> createState() => _SummonAppState();
}

class _SummonAppState extends State<_SummonApp> {
  final _navigatorKey = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<FileSystem>(
          lazy: false,
          create: (context) => LocalFileSystem(),
        ),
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
        RepositoryProvider<AppActivityRepository>(
          lazy: false,
          create: (context) {
            return AppActivityRepositoryImpl(
              LocalAppActivityDatasource(RepositoryProvider.of(context)),
              PlatformAppActivityDatasource(),
            )..startSync();
          },
          dispose: (repository) => repository.close(),
        ),
        RepositoryProvider<AppIconRepository>(
          create: (context) {
            return AppIconRepositoryImpl(PlatformAppIconDatasource());
          },
        ),
        RepositoryProvider<MenuBarRepository>(
          lazy: false,
          create: (context) {
            return MenuBarRepositoryImpl(PlatformMenuBarDatasource());
          },
          dispose: (repository) => repository.close(),
        ),
        RepositoryProvider<ShortcutConflictsRepository>(
          create: (context) {
            return ShortcutConflictsRepositoryImpl(
              PlatformShortcutConflictsDatasource(),
            );
          },
          dispose: (repository) => repository.close(),
        ),
        RepositoryProvider<ShortcutValidationRepository>(
          create: (context) {
            return ShortcutValidationRepositoryImpl(
              LocalShortcutValidationDatasource(RepositoryProvider.of(context)),
              PlatformShortcutValidationDatasource(),
              RepositoryProvider.of(context),
            );
          },
          dispose: (repository) => repository.close(),
        ),
      ],
      child: PanelNavigationReset(
        navigatorKey: _navigatorKey,
        child: ShortcutValidationTrigger(
          child: MaterialApp(
            title: 'Summon',
            navigatorKey: _navigatorKey,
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
                      applicationBundleId: app.bundleId,
                    );
                  },
                );
              }

              return null;
            },
          ),
        ),
      ),
    );
  }
}
