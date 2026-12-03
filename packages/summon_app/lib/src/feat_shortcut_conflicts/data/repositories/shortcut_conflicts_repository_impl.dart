import 'dart:async';

import '../../../domain_models/shortcut.dart';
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
        shortcuts.map((shortcut) => shortcut.toConflictQuery()).toList(),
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

extension on Shortcut {
  ConflictQueryDto toConflictQuery() {
    return .new(
      shortcutId: id,
      letter: key.letter,
      isCmd: key.isCmd,
      isShift: key.isShift,
      isCtrl: key.isCtrl,
      isOption: key.isOption,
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
