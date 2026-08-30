import '../../../../core/errors/failure.dart';

/// Raised when a lesson (or its progress) cannot be found in the Learn
/// feature's catalog/storage.
class LessonNotFoundFailure extends Failure {
  const LessonNotFoundFailure({required super.message, super.code});
}
