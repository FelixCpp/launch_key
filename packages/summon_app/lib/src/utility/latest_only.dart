/// Führt asynchrone Aufgaben aus und liefert nur das Ergebnis der zuletzt gestarteten.
///
/// Wird [run] erneut aufgerufen, bevor eine frühere Aufgabe fertig ist, liefert die frühere
/// `null` – ihr Ergebnis ist veraltet und wird verworfen.
final class LatestOnly {
  var _token = 0;

  Future<T?> run<T extends Object>(Future<T> Function() task) async {
    final token = ++_token;
    final result = await task();
    return token == _token ? result : null;
  }
}
