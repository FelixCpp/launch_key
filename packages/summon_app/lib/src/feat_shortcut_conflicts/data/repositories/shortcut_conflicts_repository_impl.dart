import 'dart:async';

import '../../../domain_models/shortcut.dart';
import '../../../domain_models/shortcut_key.dart';
import '../../../platform_models/shortcut_conflicts_api.g.dart';
import '../../../utility/latest_only.dart';
import '../../domain/models/shortcut_conflict.dart';
import '../../domain/repositories/shortcut_conflicts_repository.dart';
import '../datasources/platform_shortcut_conflicts_datasource.dart';

final class ShortcutConflictsRepositoryImpl(
  final PlatformShortcutConflictsDatasource platformDatasource,
) implements ShortcutConflictsRepository {
  final _reportController =
      StreamController<ShortcutConflictReport>.broadcast();
  var _report = ShortcutConflictReport.initial();
  final _latestScan = LatestOnly();

  @override
  Future<void> scan(List<Shortcut> shortcuts) async {
    final result = await _latestScan.run(() async {
      final isTrusted = await platformDatasource.isAccessibilityTrusted();
      final dtos = await platformDatasource.scan(
        [
          for (final shortcut in shortcuts)
            shortcut.key.toConflictQuery(shortcutId: shortcut.id),
        ],
      );
      return (isTrusted: isTrusted, dtos: dtos);
    });

    if (result == null) {
      return;
    }
    final (:isTrusted, :dtos) = result;

    final conflicts = <ShortcutId, List<ShortcutConflict>>{};
    for (final dto in dtos) {
      conflicts
          .putIfAbsent(ShortcutId(dto.shortcutId), () => [])
          .add(dto.toDomain());
    }

    _publish(
      ShortcutConflictReport(
        conflicts: ShortcutConflictMap(Map.unmodifiable(conflicts)),
        isAccessibilityTrusted: isTrusted,
      ),
    );
  }

  @override
  Stream<ShortcutConflictReport> observeReport() async* {
    yield _report;
    yield* _reportController.stream;
  }

  @override
  Future<ShortcutKeyConflicts> check(ShortcutKey key) async {
    final isTrusted = await platformDatasource.isAccessibilityTrusted();
    final dtos = await platformDatasource.scan([
      key.toConflictQuery(shortcutId: 0),
    ]);
    return (
      conflicts: [for (final dto in dtos) dto.toDomain()],
      isAccessibilityTrusted: isTrusted,
    );
  }

  @override
  Future<void> requestAccessibility() {
    return platformDatasource.requestAccessibility();
  }

  @override
  Future<void> close() {
    return _reportController.close();
  }

  void _publish(ShortcutConflictReport report) {
    _report = report;
    _reportController.add(report);
  }
}

extension on ShortcutKey {
  ConflictQueryDto toConflictQuery({required int shortcutId}) {
    return .new(
      shortcutId: shortcutId,
      letter: letter,
      isCmd: isCmd,
      isShift: isShift,
      isCtrl: isCtrl,
      isOption: isOption,
    );
  }
}

extension on ShortcutConflictDto {
  ShortcutConflict toDomain() {
    return .new(
      source: switch (sourceType) {
        .application => .application(
          name: sourceName,
          bundleId: sourceBundleId,
        ),
        .system => const .system(),
      },
      action: action,
    );
  }
}
