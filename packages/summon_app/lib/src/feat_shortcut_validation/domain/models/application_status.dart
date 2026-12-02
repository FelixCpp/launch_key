import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain_models/shortcut.dart';

part 'application_status.freezed.dart';

@freezed
sealed class ApplicationStatus with _$ApplicationStatus {
  const factory missing() = _Missing;
  const factory relocated(ApplicationPath newPath) = _Relocated;
}

extension type const ApplicationStatusMap(
  Map<ApplicationId, ApplicationStatus> value,
) implements Map<ApplicationId, ApplicationStatus> {
  ApplicationStatus? of(Shortcut shortcut) {
    return value[shortcut.applicationId];
  }
}
