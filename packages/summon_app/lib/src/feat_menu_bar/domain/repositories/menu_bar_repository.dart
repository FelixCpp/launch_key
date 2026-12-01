abstract interface class MenuBarRepository {
  Future<void> quitApp();
  Stream<bool> observePanelVisibility();
  Future<void> close();
}
