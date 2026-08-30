import '../../../../core/errors/failure.dart';

/// Raised when an artwork's canvas strokes cannot be found in the Drawing
/// feature's storage.
class ArtworkNotFoundFailure extends Failure {
  const ArtworkNotFoundFailure({required super.message, super.code});
}
