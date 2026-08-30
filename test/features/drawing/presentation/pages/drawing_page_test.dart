import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:kids_draw_pro/app/providers/repository_providers.dart';
import 'package:kids_draw_pro/app/providers/service_providers.dart';
import 'package:kids_draw_pro/features/drawing/domain/entities/canvas_drawing.dart';
import 'package:kids_draw_pro/features/drawing/domain/repositories/drawing_repository.dart';
import 'package:kids_draw_pro/features/drawing/presentation/pages/drawing_page.dart';
import 'package:kids_draw_pro/features/drawing/presentation/widgets/drawing_canvas.dart';
import 'package:kids_draw_pro/features/drawing/presentation/widgets/drawing_toolbar.dart';
import '../../../../support/support.dart';

class MockDrawingRepository extends Mock implements DrawingRepository {}

void main() {
  late MockDrawingRepository mockRepository;
  late FakeAnalyticsService fakeAnalytics;

  setUp(() {
    mockRepository = MockDrawingRepository();
    fakeAnalytics = FakeAnalyticsService();
    when(() => mockRepository.getPreference(any())).thenAnswer((_) async => null);
    when(() => mockRepository.putPreference(any(), any())).thenAnswer((_) async {});
    registerFallbackValue(CanvasDrawing(
      artworkId: '',
      updatedAt: DateTime.now(),
    ));
  });

  Widget createTestWidget() {
    return ProviderScope(
      overrides: [
        RepositoryProviders.drawingRepository.overrideWithValue(mockRepository),
        ServiceProviders.analyticsService.overrideWithValue(fakeAnalytics),
        ServiceProviders.appInfoService.overrideWithValue(FakeAppInfoService()),
      ],
      child: const LocalizationTestWrapper(
        child: DrawingPage(),
      ),
    );
  }

  group('DrawingPage Widget Tests', () {
    testWidgets('renders canvas and toolbar after initialization', (tester) async {
      tester.view.physicalSize = const Size(1200, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      when(() => mockRepository.loadDraft(any())).thenAnswer((_) async => CanvasDrawing(
        artworkId: DrawingRepository.globalDraftId,
        updatedAt: DateTime.now(),
      ));

      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      expect(find.byType(DrawingCanvas), findsOneWidget);
      expect(find.byType(DrawingToolbar), findsOneWidget);
    });

    testWidgets('tracks analytics when color is tapped', (tester) async {
      tester.view.physicalSize = const Size(1200, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      when(() => mockRepository.loadDraft(any())).thenAnswer((_) async => CanvasDrawing(
        artworkId: DrawingRepository.globalDraftId,
        updatedAt: DateTime.now(),
      ));

      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      // Expand panel to see colors
      await tester.tap(find.text('Brush Options'));
      await tester.pumpAndSettle();

      // Find the "Red" color button by tooltip
      final redFinder = find.byTooltip('Red');
      
      await tester.ensureVisible(redFinder);
      await tester.tap(redFinder);
      await tester.pump();

      expect(fakeAnalytics.recorded.any((e) => e.name == 'drawing_color_changed'), isTrue);
    });
  });
}
