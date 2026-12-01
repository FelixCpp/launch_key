abstract interface class MenuBarRepository {
  /// Beendet Summon vollständig; das Menüleisten-Symbol verschwindet.
  Future<void> quitApp();

  /// Liefert `true`, sobald das Panel geöffnet wird, und `false` beim Ausblenden.
  Stream<bool> observePanelVisibility();

  Future<void> close();
}
