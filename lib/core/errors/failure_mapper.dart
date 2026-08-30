import '../exceptions/app_exception.dart';
import 'failure.dart';

/// Maps an infrastructure-layer exception to the closest [Failure] a
/// repository should surface upward.
///
/// Per the Clean Architecture error-handling contract (MDS-002 §9):
///   Infrastructure -> throws AppException
///   Repository     -> catches AppException, yields Failure
///   Controller     -> updates UI state from Failure
///   Widget         -> shows a friendly message
///
/// Repositories delegate to [toFailure] so the AppException -> Failure
/// mapping is consistent across every feature and raw exceptions never
/// cross a repository boundary. Unknown types fall back to [UnknownFailure]
/// — never rethrown.
abstract final class FailureMapper {
  const FailureMapper._();

  static Failure toFailure(Object error) {
    if (error is CacheException) {
      return NotFoundFailure(message: error.message);
    }
    if (error is DataSourceException) {
      return StorageFailure(message: error.message);
    }
    if (error is PlatformOperationException) {
      return StorageFailure(message: error.message);
    }
    return const UnknownFailure();
  }
}
