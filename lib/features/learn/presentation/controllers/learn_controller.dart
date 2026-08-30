import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/providers/repository_providers.dart';
import '../../../../shared/models/view_state.dart';
import '../../application/state/learn_state.dart';
import '../../domain/entities/lesson.dart';
import '../../domain/entities/lesson_progress.dart';
import '../../domain/repositories/learn_repository.dart';

/// Controller for the Learn experience (Feature-08A).
class LearnController extends Notifier<LearnState> {
  @override
  LearnState build() {
    Future.microtask(loadCategories);
    return LearnState.initial();
  }

  LearnRepository get _repository => ref.read(RepositoryProviders.learnRepository);

  Future<void> loadCategories() async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await ViewState.guard(() => _repository.getCategories());
    
    if (result.hasData) {
      state = state.copyWith(
        categories: result.dataOrNull ?? [],
        isLoading: false,
      );
    } else {
      state = state.copyWith(
        isLoading: false,
        error: result.failureOrNull,
      );
    }
  }

  Future<void> loadLessons(String? categoryId) async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await ViewState.guard(() => _repository.getLessons(categoryId: categoryId));

    if (result.hasData) {
      state = state.copyWith(
        lessons: result.dataOrNull ?? [],
        isLoading: false,
      );
    } else {
      state = state.copyWith(
        isLoading: false,
        error: result.failureOrNull,
      );
    }
  }
}

/// Provider for the Learn controller.
final learnControllerProvider = NotifierProvider<LearnController, LearnState>(
  LearnController.new,
);

/// Provider for a specific lesson by ID.
final lessonProvider = FutureProvider.family<Lesson, String>((ref, id) {
  return ref.read(RepositoryProviders.learnRepository).getLessonById(id);
});

/// Provider for a specific lesson's progress by ID (Phase 8B-7 Fix).
final lessonProgressProvider = FutureProvider.family<LessonProgress, String>((ref, id) {
  return ref.read(RepositoryProviders.learnRepository).getProgress(id);
});

/// Data structure for surafcing a lesson to continue (Phase 8C-1).
class ContinueLearningData {
  const ContinueLearningData({required this.lesson, required this.progress});
  final Lesson lesson;
  final LessonProgress progress;
}

/// Provider for the most recently active incomplete lesson (Phase 8C-1).
final continueLearningProvider = FutureProvider<ContinueLearningData?>((ref) async {
  final repository = ref.read(RepositoryProviders.learnRepository);
  final allProgress = await repository.getAllProgress();
  
  if (allProgress.isEmpty) return null;

  // Filter for in-progress lessons (Phase 8C-2)
  final inProgress = allProgress.where((p) => p.status == LessonStatus.inProgress).toList();
  
  if (inProgress.isEmpty) return null;

  // Sort by lastActivityAt descending
  inProgress.sort((a, b) => b.lastActivityAt.compareTo(a.lastActivityAt));

  final latest = inProgress.first;
  final lesson = await repository.getLessonById(latest.lessonId);

  return ContinueLearningData(lesson: lesson, progress: latest);
});

/// Data structure for the high-level learning summary (Phase 8C-5).
class LearningSummaryData {
  const LearningSummaryData({required this.completedCount, required this.inProgressCount});
  final int completedCount;
  final int inProgressCount;
}

/// Provider for the high-level learning summary (Phase 8C-5).
final learningSummaryProvider = FutureProvider<LearningSummaryData>((ref) async {
  final repository = ref.read(RepositoryProviders.learnRepository);
  final allProgress = await repository.getAllProgress();

  final completedCount = allProgress.where((p) => p.status == LessonStatus.completed).length;
  final inProgressCount = allProgress.where((p) => p.status == LessonStatus.inProgress).length;

  return LearningSummaryData(
    completedCount: completedCount,
    inProgressCount: inProgressCount,
  );
});
