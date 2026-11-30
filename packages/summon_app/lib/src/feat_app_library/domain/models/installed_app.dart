import 'package:freezed_annotation/freezed_annotation.dart';

part 'installed_app.freezed.dart';

@freezed
class const InstalledApp({
  required final String name,
  required final String bundleId,
  required final String path,
}) with _$InstalledApp;

/// Auswahl aus einer Liste installierter Apps.
extension InstalledAppQueries on Iterable<InstalledApp> {
  /// Alle Apps, deren Name [query] enthält.
  ///
  /// Groß-/Kleinschreibung und umgebende Leerzeichen werden ignoriert, ein
  /// leeres [query] lässt die Liste unverändert.
  List<InstalledApp> matching(String query) {
    final needle = query.trim().toLowerCase();
    if (needle.isEmpty) {
      return toList();
    }

    return where((app) => app.name.toLowerCase().contains(needle)).toList();
  }
}
