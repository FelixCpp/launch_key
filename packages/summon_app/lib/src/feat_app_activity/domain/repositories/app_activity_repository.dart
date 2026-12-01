abstract interface class AppActivityRepository {
  /// `true`, wenn Hotkeys Apps starten; `false`, wenn Summon stumm ist und
  /// Tastendrücke still schluckt.
  Future<bool> isActive();

  Stream<bool> observeIsActive();

  /// Speichert den Zustand dauerhaft; die Plattform folgt über [startSync].
  Future<void> setActive(bool isActive);

  /// Überträgt den gespeicherten Zustand an die Plattform – jetzt und bei jeder Änderung.
  Future<void> startSync();

  Future<void> close();
}
