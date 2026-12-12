import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/network/failures.dart';

String localizedFailure(AppLocalizations strings, AppFailure failure) {
  return switch (failure.kind) {
    FailureKind.validation => strings.failureValidation,
    FailureKind.unauthorized => strings.failureUnauthorized,
    FailureKind.forbidden => strings.failureForbidden,
    FailureKind.notFound => strings.failureNotFound,
    FailureKind.conflict => strings.failureConflict,
    FailureKind.network => strings.failureNetwork,
    FailureKind.timeout => strings.failureTimeout,
    FailureKind.server => strings.failureServer,
    FailureKind.unknown => strings.failureUnknown,
  };
}
