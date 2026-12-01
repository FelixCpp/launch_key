import '../../domain/repositories/menu_bar_repository.dart';
import '../datasources/platform_menu_bar_datasource.dart';

final class const MenuBarRepositoryImpl(
  final PlatformMenuBarDatasource platformDatasource,
) implements MenuBarRepository {
  @override
  Future<void> quitApp() {
    return platformDatasource.quitApp();
  }

  @override
  Stream<bool> observePanelVisibility() {
    return platformDatasource.observePanelVisibility();
  }

  @override
  Future<void> close() {
    return platformDatasource.close();
  }
}
