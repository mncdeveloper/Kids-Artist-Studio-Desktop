import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:kids_draw_pro/features/learn/domain/entities/lesson.dart';
import 'package:kids_draw_pro/features/learn/domain/repositories/learn_repository.dart';
import 'package:kids_draw_pro/features/learn/domain/entities/lesson_progress.dart';
import 'package:kids_draw_pro/features/learn/presentation/pages/lesson_viewer_page.dart';
import 'package:kids_draw_pro/features/learn/presentation/widgets/stroke_demonstration_player.dart';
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
      LessonStep(
        stepNumber: 1, 
        title: 'Step 1', 
        instruction: 'Do 1', 
        tip: 'Tip 1',
        demonstration: StepDemonstration(
          strokes: [
            DemonstrationStroke(points: [0, 0, 100, 100]),
          ],
        ),
      ),
      LessonStep(stepNumber: 2, title: 'Step 2', instruction: 'Do 2'),
    ],
  );

  setUp(() {
    mockRepository = MockLearnRepository();
    when(() => mockRepository.getLessonById(any())).thenAnswer((_) async => tLesson);
    when(() => mockRepository.getProgress(any())).thenAnswer((_) async => LessonProgress(
          lessonId: 'test-lesson',
          completed: false,
          lastActivityAt: DateTime.now(),
        ));
    when(() => mockRepository.setProgress(any())).thenAnswer((_) async {});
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

  testWidgets('renders lesson content and navigates steps', (tester) async {
    // Set a larger surface size to avoid scrolling issues in tests
    await tester.binding.setSurfaceSize(const Size(800, 1000));
    
    await tester.pumpWidget(createTestWidget());
    await tester.pumpAndSettle();

    // Initial step 1
    expect(find.text('Test Lesson'), findsOneWidget);
    expect(find.text('Step 1 of 2'), findsOneWidget);
    expect(find.text('Step 1'), findsOneWidget);
    expect(find.text('Do 1'), findsOneWidget);
    expect(find.text('Tip 1'), findsOneWidget);
    
    // Demonstration player should be present
    expect(find.byType(StrokeDemonstrationPlayer), findsOneWidget);

    // Previous should be missing
    expect(find.text('Previous'), findsNothing);
    
    // Tap Next - Should be blocked by validation (Phase 8B-7)
    await tester.tap(find.text('Next Step'));
    await tester.pumpAndSettle();
    expect(find.text('Step 1 of 2'), findsOneWidget); // Still on step 1
    expect(find.text('Try drawing first!'), findsOneWidget); // SnackBar hint

    // Dismiss SnackBar
    await tester.pumpAndSettle(const Duration(seconds: 3));

    // Simulate drawing
    final canvasFinder = find.byType(PracticeCanvas);
    await tester.ensureVisible(canvasFinder);
    await tester.tap(canvasFinder);
    await tester.pumpAndSettle();

    // Tap Next - Should now succeed
    final nextBtnFinder = find.text('Next Step');
    await tester.ensureVisible(nextBtnFinder);
    await tester.tap(nextBtnFinder);
    await tester.pumpAndSettle();
    
    // Step 2
    expect(find.text('Step 2 of 2'), findsOneWidget);
    expect(find.text('Step 2'), findsOneWidget);
    expect(find.text('Do 2'), findsOneWidget);
    
    // No demonstration on step 2
    expect(find.byType(StrokeDemonstrationPlayer), findsNothing);

    // Previous should be visible
    expect(find.text('Previous'), findsOneWidget);
    // Next should change to Finish
    expect(find.text('Next Step'), findsNothing);
    expect(find.text('Finish'), findsOneWidget);
    
    // Tap Previous
    await tester.tap(find.text('Previous'));
    await tester.pumpAndSettle();
    
    // Back to step 1
    expect(find.text('Step 1 of 2'), findsOneWidget);
    expect(find.byType(StrokeDemonstrationPlayer), findsOneWidget);
  });
}
