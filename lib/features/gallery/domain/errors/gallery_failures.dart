import '../../../../core/errors/failure.dart';

/// Raised when a Gallery artwork (metadata) cannot be found in the
/// Gallery feature's storage.
class GalleryItemNotFoundFailure extends Failure {
  const GalleryItemNotFoundFailure({required super.message, super.code});
}
