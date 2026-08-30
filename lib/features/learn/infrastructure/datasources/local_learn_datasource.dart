import 'package:hive_flutter/hive_flutter.dart';
import '../../../../core/constants/hive_box_names.dart';
import '../../domain/entities/lesson.dart';
import '../../domain/entities/lesson_catalog.dart';
import '../../domain/entities/lesson_progress.dart';
import '../models/lesson_progress_model.dart';
import 'learn_datasource.dart';

/// Static/local implementation of [LearnDatasource] (Feature-08A-1).
///
/// Provides categories and lessons from the [LessonCatalog].
class LocalLearnDatasource implements LearnDatasource {
  const LocalLearnDatasource();

  Future<Box<LessonProgressModel>> _openBox() async {
    return Hive.openBox<LessonProgressModel>(HiveBoxNames.learnProgress);
  }

  @override
  Future<List<LessonCategory>> getCategories() async {
    return LessonCatalog.getCategories();
  }

  @override
  Future<List<Lesson>> getLessonCatalog() async {
    return LessonCatalog.getAllLessons();
  }

  @override
  Future<List<LessonProgress>> getProgressRows() async {
    final box = await _openBox();
    return box.values.map((model) => model.toEntity()).toList();
  }

  @override
  Future<void> putProgress(LessonProgress progress) async {
    final box = await _openBox();
    await box.put(progress.lessonId, LessonProgressModel.fromEntity(progress));
  }
}
