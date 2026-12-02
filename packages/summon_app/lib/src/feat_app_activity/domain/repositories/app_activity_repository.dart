abstract interface class AppActivityRepository {
  Future<bool> isActive();
  Stream<bool> observeIsActive();
  Future<void> setActive(bool isActive);
  Future<void> startSync();
  Future<void> close();
}
