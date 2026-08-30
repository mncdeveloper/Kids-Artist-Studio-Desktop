import 'package:equatable/equatable.dart';

/// Base class for all failures surfaced from the Domain/Application layers
/// to the Presentation layer.
///
/// Failures are the "safe", UI-facing representation of an error.
/// Raw exceptions must never cross a repository boundary — see
/// [core/exceptions/app_exception.dart] for the infrastructure-layer
/// counterpart.
///
/// This is a foundation skeleton only. Feature-specific failures should
/// extend this class inside their own `domain/` layer.
abstract class Failure extends Equatable {
  const Failure({required this.message, this.code});

  final String message;
  final String? code;

  @override
  List<Object?> get props => [message, code];
}

/// Generic unexpected failure. Used only as a last-resort fallback.
class UnknownFailure extends Failure {
  const UnknownFailure({super.message = 'Something went wrong.', super.code});
}

/// Raised when a local storage (Hive) operation fails at the repository
/// boundary.
class StorageFailure extends Failure {
  const StorageFailure({required super.message, super.code});
}

/// Raised when cached/expected data cannot be found.
class NotFoundFailure extends Failure {
  const NotFoundFailure({required super.message, super.code});
}

/// Raised when image export or sharing fails (Release 1).
class ExportFailure extends Failure {
  const ExportFailure({required super.message, super.code});
}
