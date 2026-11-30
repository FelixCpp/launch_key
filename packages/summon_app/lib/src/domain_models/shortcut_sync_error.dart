import 'package:freezed_annotation/freezed_annotation.dart';

part 'shortcut_sync_error.freezed.dart';

@freezed
sealed class ShortcutSyncError with _$ShortcutSyncError {
  const factory unknownKey({
    required int shortcutId,
  }) = _UnknownKey;

  const factory alreadyTaken({
    required int shortcutId,
  }) = _AlreadyTaken;

  const factory system({
    required int shortcutId,
    int? osStatus,
  }) = _System;
}
