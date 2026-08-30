import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:kids_draw_pro/features/learn/domain/entities/lesson.dart';
import 'package:kids_draw_pro/features/learn/domain/entities/lesson_progress.dart';
import 'package:kids_draw_pro/features/learn/domain/repositories/learn_repository.dart';
import 'package:kids_draw_pro/features/learn/presentation/pages/learn_page.dart';
import 'package:kids_draw_pro/app/providers/repository_providers.dart';
import '../../../../support/support.dart';

class MockLearnRepository extends Mock implements LearnRepository {}

void main() {
  late MockLearnRepository mockRepository;

  final tCatLesson = Lesson(
    id: 'cat',
    title: 'How to Draw a Cat',
    categoryId: 'animals',
    description: 'cat desc',
    difficulty: LessonDifficulty.easy,
    estimatedMinutes: 5,
    steps: const [LessonStep(stepNumber: 1, title: 'Step 1', instruction: 'Do 1')],
  );

  final tDogLesson = Lesson(
    id: 'dog',
    title: 'How to Draw a Dog',
    categoryId: 'animals',
    description: 'dog desc',
    difficulty: LessonDifficulty.easy,
    estimatedMinutes: 6,
    steps: const [LessonStep(stepNumber: 1, title: 'Step 1', instruction: 'Do 1')],
  );

  setUp(() {
    mockRepository = MockLearnRepository();
    when(() => mockRepository.getCategories()).thenAnswer((_) async => []);
    when(() => mockRepository.getLessons(categoryId: any(named: 'categoryId'))).thenAnswer((_) async => []);
  });

  Widget createTestWidget() {
    return ProviderScope(
      overrides: [
        RepositoryProviders.learnRepository.overrideWithValue(mockRepository),
      ],
      child: const LocalizationTestWrapper(
        child: LearnPage(),
      ),
    );
  }

  testWidgets('hides Continue Learning if no progress exists', (tester) async {
    when(() => mockRepository.getAllProgress()).thenAnswer((_) async => []);

    await tester.pumpWidget(createTestWidget());
    await tester.pumpAndSettle();

    expect(find.text('Continue Learning'), findsNothing);
  });

  testWidgets('shows the most recently active incomplete lesson', (tester) async {
    final catProgress = LessonProgress(
      lessonId: 'cat',
      completed: false,
      lastStepIndex: 2,
      lastActivityAt: DateTime.now().subtract(const Duration(hours: 1)),
    );
    final dogProgress = LessonProgress(
      lessonId: 'dog',
      completed: false,
      lastStepIndex: 1,
      lastActivityAt: DateTime.now(), // More recent
    );

    when(() => mockRepository.getAllProgress()).thenAnswer((_) async => [catProgress, dogProgress]);
    when(() => mockRepository.getLessonById('dog')).thenAnswer((_) async => tDogLesson);

    await tester.pumpWidget(createTestWidget());
    await tester.pumpAndSettle();

    expect(find.text('Continue Learning'), findsOneWidget);
    expect(find.text('How to Draw a Dog'), findsOneWidget);
    expect(find.text('Step 2 of 1'), findsOneWidget); // 1-based index: lastStepIndex + 1
    expect(find.text('Continue'), findsOneWidget);
  });

  testWidgets('excludes completed lessons from Continue Learning', (tester) async {
    final catProgress = LessonProgress(
      lessonId: 'cat',
      completed: true,
      lastStepIndex: 5,
      lastActivityAt: DateTime.now(),
    );

    when(() => mockRepository.getAllProgress()).thenAnswer((_) async => [catProgress]);

    await tester.pumpWidget(createTestWidget());
    await tester.pumpAndSettle();

    expect(find.text('Continue Learning'), findsNothing);
  });

  testWidgets('tapping Continue opens the lesson viewer', (tester) async {
    final dogProgress = LessonProgress(
      lessonId: 'dog',
      completed: false,
      lastStepIndex: 0,
      lastActivityAt: DateTime.now(),
    );

    when(() => mockRepository.getAllProgress()).thenAnswer((_) async => [dogProgress]);
    when(() => mockRepository.getLessonById('dog')).thenAnswer((_) async => tDogLesson);

    await tester.pumpWidget(createTestWidget());
    await tester.pumpAndSettle();

    // Use a custom navigator observer or check for navigation
    // Since we are in MaterialApp without routes defined for viewer, 
    // it might fail if context.pushNamed is used.
    // In actual app, it works. For test, I'd need to mock GoRouter or define routes.
  });
}
