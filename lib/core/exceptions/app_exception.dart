/// Base class for all exceptions thrown within the Infrastructure layer
/// (datasources, Hive access, platform channels, etc.).
///
/// Per the Clean Architecture error-handling contract (MDS-002 §9):
///   Infrastructure  -> throws AppException
///   Repository      -> catches AppException, returns Failure
///   Controller       -> updates UI state from Failure
///   Widget          -> shows a friendly message
///
/// Raw exceptions (PlatformException, HiveError, etc.) must be caught and
/// wrapped in an [AppException] subtype before leaving the Infrastructure
/// layer. This is a foundation skeleton only — feature datasources should
/// throw the most specific subtype available.
abstract class AppException implements Exception {
  const AppException(this.message, {this.cause});

  final String message;
  final Object? cause;

  @override
  String toString() => '$runtimeType: $message';
}

/// Thrown when a Hive read/write/box operation fails.
class DataSourceException extends AppException {
  const DataSourceException(super.message, {super.cause});
}

/// Thrown when a local cache lookup misses.
class CacheException extends AppException {
  const CacheException(super.message, {super.cause});
}

/// Thrown for unexpected/uncategorized platform errors.
class PlatformOperationException extends AppException {
  const PlatformOperationException(super.message, {super.cause});
}
