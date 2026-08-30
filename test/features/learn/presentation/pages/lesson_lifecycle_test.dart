import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:kids_draw_pro/features/learn/domain/entities/lesson.dart';
import 'package:kids_draw_pro/features/learn/domain/entities/lesson_progress.dart';
import 'package:kids_draw_pro/features/learn/domain/repositories/learn_repository.dart';
import 'package:kids_draw_pro/features/learn/presentation/pages/lesson_viewer_page.dart';
import 'package:kids_draw_pro/features/learn/presentation/widgets/practice_canvas.dart';
import 'package:kids_draw_pro/app/providers/repository_providers.dart';

class MockLearnRepository extends Mock implements LearnRepository {}
class LessonProgressFake extends Fake implements LessonProgress {}

void main() {
  setUpAll(() {
    registerFallbackValue(LessonProgressFake());
  });

  late MockLearnRepository mockRepository;

  final tLesson = Lesson(
    id: 'test-lesson',
    title: 'Test Lesson',
    categoryId: 'animals',
    description: 'description',
    difficulty: LessonDifficulty.easy,
    estimatedMinutes: 5,
    steps: const [
      LessonStep(stepNumber: 1, title: 'Step 1', instruction: 'Do 1'),
    ],
  );

  setUp(() {
    mockRepository = MockLearnRepository();
    when(() => mockRepository.getLessonById(any())).thenAnswer((_) async => tLesson);
  });

  test('LessonProgress status derivation correctly identifies states', () {
    final now = DateTime.now();
    
    // NOT STARTED
    final notStarted = LessonProgress(
      lessonId: '1', completed: false, lastActivityAt: now, practiceStrokes: const {},
    );
    expect(notStarted.status, equals(LessonStatus.notStarted));

    // IN PROGRESS (with strokes)
    final inProgressStrokes = LessonProgress(
      lessonId: '1', completed: false, lastActivityAt: now, practiceStrokes: {0: [[1.0, 1.0]]},
    );
    expect(inProgressStrokes.status, equals(LessonStatus.inProgress));

    // IN PROGRESS (on step 2)
    final inProgressStep = LessonProgress(
      lessonId: '1', completed: false, lastStepIndex: 1, lastActivityAt: now,
    );
    expect(inProgressStep.status, equals(LessonStatus.inProgress));

    // COMPLETED
    final completed = LessonProgress(
      lessonId: '1', completed: true, lastActivityAt: now,
    );
    expect(completed.status, equals(LessonStatus.completed));
  });

  testWidgets('Full completion lifecycle results in completion screen', (tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 2000));
    
    final now = DateTime.now();
    var currentProgress = LessonProgress(
      lessonId: 'test-lesson', completed: false, lastActivityAt: now,
    );

    when(() => mockRepository.getProgress(any())).thenAnswer((_) async => currentProgress);
    when(() => mockRepository.setProgress(any())).thenAnswer((inv) async {
      currentProgress = inv.positionalArguments[0] as LessonProgress;
    });

    final router = GoRouter(
      initialLocation: '/viewer/test-lesson',
      routes: [
        GoRoute(
          path: '/viewer/:lessonId',
          builder: (context, state) => LessonViewerPage(lessonId: state.pathParameters['lessonId']!),
        ),
        GoRoute(
          path: '/completion/:lessonId',
          name: 'lesson_completion',
          builder: (context, state) => const Scaffold(body: Text('COMPLETION_SCREEN')),
        ),
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          RepositoryProviders.learnRepository.overrideWithValue(mockRepository),
        ],
        child: MaterialApp.router(
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();

    // 1. Draw a stroke
    final canvasFinder = find.byType(PracticeCanvas);
    await tester.ensureVisible(canvasFinder);
    // Use drag to ensure a multi-point stroke
    await tester.drag(canvasFinder, const Offset(50, 50));
    await tester.pumpAndSettle();

    // 2. Finish lesson
    final finishBtn = find.text('Finish');
    await tester.ensureVisible(finishBtn);
    await tester.tap(finishBtn);
    await tester.pumpAndSettle();

    // Verify setProgress was called with completed = true
    verify(() => mockRepository.setProgress(any(that: isA<LessonProgress>().having((p) => p.completed, 'completed', isTrue)))).called(1);
    
    // Verify navigation to completion screen happened
    expect(find.text('COMPLETION_SCREEN'), findsOneWidget);
  });
}
