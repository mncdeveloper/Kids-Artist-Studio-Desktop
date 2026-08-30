import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:kids_draw_pro/features/learn/domain/entities/lesson.dart';
import 'package:kids_draw_pro/features/learn/domain/entities/lesson_progress.dart';
import 'package:kids_draw_pro/features/learn/domain/repositories/learn_repository.dart';
import 'package:kids_draw_pro/features/learn/infrastructure/datasources/learn_datasource.dart';
import 'package:kids_draw_pro/features/learn/infrastructure/repositories/learn_repository_impl.dart';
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
      LessonStep(stepNumber: 2, title: 'Step 2', instruction: 'Do 2'),
    ],
  );

  setUp(() {
    mockRepository = MockLearnRepository();
    when(() => mockRepository.getLessonById(any())).thenAnswer((_) async => tLesson);
  });

  Widget createTestWidget() {
    return ProviderScope(
      overrides: [
        RepositoryProviders.learnRepository.overrideWithValue(mockRepository),
      ],
      child: const MaterialApp(
        home: Scaffold(body: LessonViewerPage(lessonId: 'test-lesson')),
      ),
    );
  }

  testWidgets('restores practice strokes when navigating back and forth', (tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 1000));

    // Start with empty progress
    var currentProgress = LessonProgress(
      lessonId: 'test-lesson',
      completed: false,
      lastActivityAt: DateTime.now(),
    );

    when(() => mockRepository.getProgress(any())).thenAnswer((_) async => currentProgress);
    when(() => mockRepository.setProgress(any())).thenAnswer((invocation) async {
      currentProgress = invocation.positionalArguments[0] as LessonProgress;
    });

    await tester.pumpWidget(createTestWidget());
    await tester.pumpAndSettle();

    // Step 1: Draw something
    final canvasFinder = find.byType(PracticeCanvas);
    await tester.ensureVisible(canvasFinder);
    await tester.tap(canvasFinder);
    await tester.pumpAndSettle();

    // Tap Next
    final nextBtn = find.text('Next Step');
    await tester.ensureVisible(nextBtn);
    await tester.tap(nextBtn);
    await tester.pumpAndSettle();

    // Verify progress was saved with strokes for step 0
    expect(currentProgress.practiceStrokes.containsKey(0), isTrue);
    expect(currentProgress.practiceStrokes[0]!.isNotEmpty, isTrue);

    // Step 2: Draw something different
    await tester.tap(canvasFinder);
    await tester.pumpAndSettle();

    // Tap Previous
    final prevBtn = find.text('Previous');
    await tester.ensureVisible(prevBtn);
    await tester.tap(prevBtn);
    await tester.pumpAndSettle();

    // Verify step 2 (index 1) strokes were saved before navigating back
    expect(currentProgress.practiceStrokes.containsKey(1), isTrue);

    // Verify Step 1 canvas is NOT empty (strokes were restored)
    final canvasState = tester.state<PracticeCanvasState>(canvasFinder);
    expect(canvasState.isEmpty, isFalse);
  });

  testWidgets('resetProgress clears all strokes and completion state', (tester) async {
    final repository = LearnRepositoryImpl(datasource: _FakeLearnDatasource());
    
    const lessonId = 'test-lesson';
    final initialProgress = LessonProgress(
      lessonId: lessonId,
      completed: true,
      lastStepIndex: 5,
      lastActivityAt: DateTime.now(),
      practiceStrokes: {
        0: [[0.0, 0.0, 1.0, 1.0]],
      },
    );

    await repository.setProgress(initialProgress);
    
    // Perform canonical reset
    await repository.resetProgress(lessonId);
    
    final resetProgress = await repository.getProgress(lessonId);
    
    expect(resetProgress.completed, isFalse);
    expect(resetProgress.lastStepIndex, equals(0));
    expect(resetProgress.practiceStrokes.isEmpty, isTrue);
  });
}

class _FakeLearnDatasource implements LearnDatasource {
  final Map<String, LessonProgress> _storage = {};

  @override
  Future<List<LessonCategory>> getCategories() async => [];
  @override
  Future<List<Lesson>> getLessonCatalog() async => [];
  @override
  Future<List<LessonProgress>> getProgressRows() async => _storage.values.toList();
  @override
  Future<void> putProgress(LessonProgress progress) async {
    _storage[progress.lessonId] = progress;
  }
}
