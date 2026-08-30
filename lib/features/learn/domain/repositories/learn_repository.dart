import '../entities/lesson.dart';
import '../entities/lesson_progress.dart';

/// Contract for the Learn feature's data access (Feature-08A-1).
///
///   UI → LearnController → LearnRepository → LearnDatasource → storage/assets
abstract interface class LearnRepository {
  /// Returns the categories in sortOrder.
  Future<List<LessonCategory>> getCategories();

  /// Returns the lessons of [categoryId] in sortOrder, or all lessons
  /// when [categoryId] is null.
  Future<List<Lesson>> getLessons({String? categoryId});

  /// Returns the lesson with [lessonId], or throws
  /// [LessonNotFoundFailure] when no such lesson exists.
  Future<Lesson> getLessonById(String lessonId);

  /// Returns the featured lessons for the Studio dashboard.
  Future<List<Lesson>> getFeaturedLessons({int limit = 5});

  /// Returns the persisted progress for [lessonId].
  Future<LessonProgress> getProgress(String lessonId);

  /// Persists [progress] for its lesson.
  Future<void> setProgress(LessonProgress progress);

  /// Resets progress for [lessonId] to a fresh practice state (Phase 8C-1A Fix).
  Future<void> resetProgress(String lessonId);

  /// Returns all persisted progress rows (Phase 8C-1).
  Future<List<LessonProgress>> getAllProgress();

  /// Returns an aggregate of the user's progress across the catalog.
  Future<LearningProgressSummary> getProgressSummary();
}
