import 'package:freezed_annotation/freezed_annotation.dart';

part 'application.freezed.dart';

extension type const ApplicationId(int value) implements int {}

extension type const ApplicationName(String value) implements String {}

extension type const ApplicationPath(String value) implements String {}

extension type const ApplicationBundleId(String value) implements String {}

@freezed
class const Application({
  required final ApplicationId id,
  required final ApplicationName name,
  required final ApplicationPath path,
  required final ApplicationBundleId bundleId,
}) with _$Application;
