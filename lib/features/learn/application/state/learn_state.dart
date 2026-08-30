import 'package:equatable/equatable.dart';
import '../../../../core/errors/failure.dart';
import '../../domain/entities/lesson.dart';

/// State for the Learn features (Feature-08A).
class LearnState extends Equatable {
  const LearnState({
    this.categories = const [],
    this.lessons = const [],
    this.isLoading = false,
    this.error,
  });

  final List<LessonCategory> categories;
  final List<Lesson> lessons;
  final bool isLoading;
  final Failure? error;

  bool get hasError => error != null;

  factory LearnState.initial() => const LearnState(isLoading: true);

  LearnState copyWith({
    List<LessonCategory>? categories,
    List<Lesson>? lessons,
    bool? isLoading,
    Failure? error,
    bool clearError = false,
  }) {
    return LearnState(
      categories: categories ?? this.categories,
      lessons: lessons ?? this.lessons,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
    );
  }

  @override
  List<Object?> get props => [categories, lessons, isLoading, error];
}
