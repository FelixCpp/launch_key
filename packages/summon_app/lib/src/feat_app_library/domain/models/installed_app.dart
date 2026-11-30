import 'package:freezed_annotation/freezed_annotation.dart';

part 'installed_app.freezed.dart';

@freezed
class const InstalledApp({
  required final String name,
  required final String bundleId,
  required final String path,
}) with _$InstalledApp;
