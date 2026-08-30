import 'package:equatable/equatable.dart';

/// High-level educational status of a lesson (Phase 8C-2).
enum LessonStatus {
  notStarted,
  inProgress,
  completed,
}

/// A user's progress on one lesson (ETS-10 contract).
///
/// Owned by the Learn feature and persisted (the *only* writable Learn
/// data — the lesson catalog itself is bundled assets). One row per
/// lesson, keyed by `lessonId` in the `learn_progress` box.
class LessonProgress extends Equatable {
  const LessonProgress({
    required this.lessonId,
    required this.completed,
    this.lastStepIndex = 0,
    this.stars = 0,
    this.completedAt,
    required this.lastActivityAt,
    this.practiceStrokes = const {},
  });

  /// The lesson this progress belongs to.
  final String lessonId;

  /// Whether the user has completed the lesson.
  final bool completed;

  /// The 0-based index of the last attempted step (Phase 8B-7).
  final int lastStepIndex;

  /// Star rating earned (0–3). 0 until the lesson is attempted/completed.
  final int stars;

  /// When the lesson was marked complete, if ever.
  final DateTime? completedAt;

  /// When the child last made progress on this lesson (Phase 8C-1).
  final DateTime lastActivityAt;

  /// Persisted freehand strokes per step index (Phase 8C-1A).
  /// Key: step index, Value: List of strokes (each stroke is [x,y,x,y...]).
  final Map<int, List<List<double>>> practiceStrokes;

  /// Whether the child has started practicing this lesson (Phase 8B-7).
  /// Updated in Phase 8D-3 to check for actual strokes in the current session.
  bool get isStarted =>
      lastStepIndex > 0 || practiceStrokes.values.any((s) => s.isNotEmpty);

  /// The canonical educational status of this lesson (Phase 8C-2).
  LessonStatus get status {
    if (completed) return LessonStatus.completed;
    if (isStarted) return LessonStatus.inProgress;
    return LessonStatus.notStarted;
  }

  LessonProgress copyWith({
    bool? completed,
    int? lastStepIndex,
    int? stars,
    DateTime? completedAt,
    DateTime? lastActivityAt,
    Map<int, List<List<double>>>? practiceStrokes,
  }) {
    return LessonProgress(
      lessonId: lessonId,
      completed: completed ?? this.completed,
      lastStepIndex: lastStepIndex ?? this.lastStepIndex,
      stars: stars ?? this.stars,
      completedAt: completedAt ?? this.completedAt,
      lastActivityAt: lastActivityAt ?? this.lastActivityAt,
      practiceStrokes: practiceStrokes ?? this.practiceStrokes,
    );
  }

  @override
  List<Object?> get props => [
        lessonId, 
        completed, 
        lastStepIndex, 
        stars, 
        completedAt, 
        lastActivityAt,
        practiceStrokes,
      ];
}

/// Aggregate of the user's progress across all lessons (ETS-10 contract).
///
/// Derived by the Learn datasource from every `learn_progress` row; used
/// by the Studio dashboard and Settings. Never persisted itself.
class LearningProgressSummary extends Equatable {
  const LearningProgressSummary({
    required this.totalLessons,
    required this.completedLessons,
    required this.totalStars,
  });

  /// Number of lessons in the bundled catalog.
  final int totalLessons;

  /// Number of lessons marked complete.
  final int completedLessons;

  /// Sum of stars earned across all lessons.
  final int totalStars;

  @override
  List<Object?> get props => [totalLessons, completedLessons, totalStars];
}
