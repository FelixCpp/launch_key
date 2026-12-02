import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain_models/application.dart';

part 'application_validation_result.freezed.dart';

@freezed
sealed class ApplicationValidationResult with _$ApplicationValidationResult {
  const factory valid(Application application) = _Valid;
  const factory moved(Application application, ApplicationPath newPath) =
      _Moved;
  const factory missing(Application application) = _Missing;
}
