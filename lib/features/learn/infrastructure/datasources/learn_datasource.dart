import '../../../../core/exceptions/app_exception.dart';
import '../../domain/entities/lesson.dart';
import '../../domain/entities/lesson_progress.dart';

/// Contract for the Learn feature's data source (Feature-08A-1).
///
/// The lesson catalog is read from local/static data; 
/// only [LessonProgress] is persisted.
abstract interface class LearnDatasource {
  /// Returns the lesson categories.
  Future<List<LessonCategory>> getCategories();

  /// Returns the whole bundled lesson catalog in catalog order.
  ///
  /// Throws an [AppException] on unexpected asset/infrastructure errors.
  Future<List<Lesson>> getLessonCatalog();

  /// Returns all persisted progress rows (one per lesson, if any).
  Future<List<LessonProgress>> getProgressRows();

  /// Persists (insert-or-replace) one progress row.
  Future<void> putProgress(LessonProgress progress);
}
