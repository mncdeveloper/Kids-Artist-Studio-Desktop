import 'package:equatable/equatable.dart';

/// Representation of lesson difficulty (Feature-08A-1).
enum LessonDifficulty {
  easy,
  medium,
  advanced,
}

/// Model for a single stroke in a demonstration (Feature-08B-2).
class DemonstrationStroke extends Equatable {
  const DemonstrationStroke({
    required this.points, // List of [x, y] pairs normalized to 1000x1000
    this.duration = const Duration(milliseconds: 800),
    this.delay = Duration.zero,
    this.strokeWidth = 6.0,
  });

  /// Points as flattened [x, y, x, y, ...] list normalized to 1000x1000.
  final List<double> points;
  final Duration duration;
  final Duration delay;
  final double strokeWidth;

  @override
  List<Object?> get props => [points, duration, delay, strokeWidth];
}

/// A sequence of strokes that demonstrate a drawing step (Feature-08B-2).
class StepDemonstration extends Equatable {
  const StepDemonstration({
    required this.strokes,
  });

  final List<DemonstrationStroke> strokes;

  @override
  List<Object?> get props => [strokes];
}

/// Model for a single step within a drawing lesson (Feature-08A-1).
class LessonStep extends Equatable {
  const LessonStep({
    required this.stepNumber,
    required this.title,
    required this.instruction,
    this.illustrationAsset,
    this.tip,
    this.demonstration,
    this.practicePrompt,
  });

  final int stepNumber;
  final String title;
  final String instruction;
  
  /// Path to the step-specific illustration (Phase 8B).
  final String? illustrationAsset;
  
  final String? tip;

  /// Animated stroke data for this step (Feature-08B-2).
  final StepDemonstration? demonstration;

  /// Optional prompt for the "Now You Try" practice section (Phase 8B-6).
  final String? practicePrompt;

  @override
  List<Object?> get props => [
    stepNumber, 
    title, 
    instruction, 
    illustrationAsset, 
    tip, 
    demonstration,
    practicePrompt,
  ];
}

/// Reusable category for grouping lessons (Feature-08A-1).
class LessonCategory extends Equatable {
  const LessonCategory({
    required this.id,
    required this.title,
    this.description,
    this.iconAsset,
    this.sortOrder = 0,
  });

  final String id;
  final String title;
  final String? description;
  final String? iconAsset;
  final int sortOrder;

  @override
  List<Object?> get props => [id, title, description, iconAsset, sortOrder];
}

/// A data-driven drawing lesson (Feature-08A-1).
class Lesson extends Equatable {
  const Lesson({
    required this.id,
    required this.title,
    required this.categoryId,
    required this.description,
    required this.difficulty,
    required this.estimatedMinutes,
    required this.steps,
    this.thumbnailAsset,
    this.sortOrder = 0,
  });

  final String id;
  final String title;
  final String categoryId;
  final String description;
  final LessonDifficulty difficulty;
  final int estimatedMinutes;
  final List<LessonStep> steps;
  
  /// Path to the lesson's main thumbnail or final illustration.
  final String? thumbnailAsset;
  
  final int sortOrder;

  @override
  List<Object?> get props => [
    id, 
    title, 
    categoryId, 
    description, 
    difficulty, 
    estimatedMinutes, 
    steps, 
    thumbnailAsset, 
    sortOrder,
  ];
}
