import '../../../../core/errors/failure_mapper.dart';
import '../../domain/entities/lesson.dart';
import '../../domain/entities/lesson_progress.dart';
import '../../domain/repositories/learn_repository.dart';
import '../datasources/learn_datasource.dart';

/// Concrete implementation of [LearnRepository] (Feature-08A-1).
///
/// Coordinates lesson catalog access through [LearnDatasource].
class LearnRepositoryImpl implements LearnRepository {
  const LearnRepositoryImpl({required LearnDatasource datasource})
      : _datasource = datasource;

  final LearnDatasource _datasource;

  @override
  Future<List<LessonCategory>> getCategories() async {
    try {
      return await _datasource.getCategories();
    } on Object catch (error) {
      throw FailureMapper.toFailure(error);
    }
  }

  @override
  Future<List<Lesson>> getLessons({String? categoryId}) async {
    try {
      final allLessons = await _datasource.getLessonCatalog();
      if (categoryId == null) return allLessons;
      return allLessons.where((l) => l.categoryId == categoryId).toList();
    } on Object catch (error) {
      throw FailureMapper.toFailure(error);
    }
  }

  @override
  Future<Lesson> getLessonById(String lessonId) async {
    try {
      final allLessons = await _datasource.getLessonCatalog();
      return allLessons.firstWhere((l) => l.id == lessonId);
    } on Object catch (error) {
      throw FailureMapper.toFailure(error);
    }
  }

  @override
  Future<List<Lesson>> getFeaturedLessons({int limit = 5}) async {
    try {
      final allLessons = await _datasource.getLessonCatalog();
      return allLessons.take(limit).toList();
    } on Object catch (error) {
      throw FailureMapper.toFailure(error);
    }
  }

  @override
  Future<LessonProgress> getProgress(String lessonId) async {
    try {
      final rows = await _datasource.getProgressRows();
      return rows.firstWhere(
        (r) => r.lessonId == lessonId,
        orElse: () => LessonProgress(
          lessonId: lessonId,
          completed: false,
          lastActivityAt: DateTime.fromMillisecondsSinceEpoch(0), // Never active
        ),
      );
    } on Object catch (error) {
      throw FailureMapper.toFailure(error);
    }
  }

  @override
  Future<void> setProgress(LessonProgress progress) async {
    try {
      await _datasource.putProgress(progress);
    } on Object catch (error) {
      throw FailureMapper.toFailure(error);
    }
  }

  @override
  Future<void> resetProgress(String lessonId) async {
    try {
      final current = await getProgress(lessonId);
      final reset = current.copyWith(
        completed: false,
        lastStepIndex: 0,
        practiceStrokes: {},
        lastActivityAt: DateTime.now(),
      );
      await setProgress(reset);
    } on Object catch (error) {
      throw FailureMapper.toFailure(error);
    }
  }

  @override
  Future<List<LessonProgress>> getAllProgress() async {
    try {
      return await _datasource.getProgressRows();
    } on Object catch (error) {
      throw FailureMapper.toFailure(error);
    }
  }

  @override
  Future<LearningProgressSummary> getProgressSummary() async {
    try {
      final catalog = await _datasource.getLessonCatalog();
      final rows = await _datasource.getProgressRows();
      
      final completed = rows.where((r) => r.completed).length;
      final totalStars = rows.fold<int>(0, (sum, r) => sum + r.stars);
      
      return LearningProgressSummary(
        totalLessons: catalog.length,
        completedLessons: completed,
        totalStars: totalStars,
      );
    } on Object catch (error) {
      throw FailureMapper.toFailure(error);
    }
  }
}
