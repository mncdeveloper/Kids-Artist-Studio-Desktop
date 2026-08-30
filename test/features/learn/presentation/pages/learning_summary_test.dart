import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:kids_draw_pro/features/learn/domain/entities/lesson_progress.dart';
import 'package:kids_draw_pro/features/learn/domain/repositories/learn_repository.dart';
import 'package:kids_draw_pro/features/learn/presentation/pages/learn_page.dart';
import 'package:kids_draw_pro/app/providers/repository_providers.dart';

class MockLearnRepository extends Mock implements LearnRepository {}

void main() {
  late MockLearnRepository mockRepository;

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
      child: const MaterialApp(
        home: LearnPage(),
      ),
    );
  }

  testWidgets('shows correct learning summary counts', (tester) async {
    final catProgress = LessonProgress(
      lessonId: 'cat',
      completed: true,
      lastActivityAt: DateTime.now(),
    );
    final dogProgress = LessonProgress(
      lessonId: 'dog',
      completed: false,
      lastStepIndex: 1,
      lastActivityAt: DateTime.now(),
    );
    final lionProgress = LessonProgress(
      lessonId: 'lion',
      completed: false,
      lastStepIndex: 0,
      lastActivityAt: DateTime.fromMillisecondsSinceEpoch(0),
    );

    when(() => mockRepository.getAllProgress()).thenAnswer((_) async => [catProgress, dogProgress, lionProgress]);

    await tester.pumpWidget(createTestWidget());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('Your Learning'), findsOneWidget);
    // Find value by checking text widget with display style
    expect(find.text('1'), findsNWidgets(2)); // One for Completed, one for In Progress
    expect(find.text('Completed'), findsOneWidget);
    expect(find.text('In Progress'), findsOneWidget);
  });
}
