import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:kids_draw_pro/app/providers/repository_providers.dart';
import 'package:kids_draw_pro/features/drawing/domain/entities/canvas_drawing.dart';
import 'package:kids_draw_pro/features/drawing/domain/repositories/drawing_repository.dart';
import 'package:kids_draw_pro/features/drawing/presentation/widgets/drawing_toolbar.dart';
import 'package:kids_draw_pro/features/drawing/presentation/widgets/drawing_canvas.dart';
import 'package:kids_draw_pro/features/drawing/application/state/drawing_state.dart';
import 'package:kids_draw_pro/features/drawing/presentation/controllers/drawing_controller.dart';
import '../../../../support/support.dart';

class MockDrawingRepository extends Mock implements DrawingRepository {}

void main() {
  late MockDrawingRepository mockRepository;

  setUp(() {
    mockRepository = MockDrawingRepository();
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
      ],
      child: const MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              Expanded(child: DrawingCanvas()),
              DrawingToolbar(),
            ],
          ),
        ),
      ),
    );
  }

  group('Phase 4B.1: Auto Collapse Tool Panel', () {
    testWidgets('panel collapses on drag start but NOT on simple tap', (tester) async {
      await tester.pumpWidget(createTestWidget());
      
      when(() => mockRepository.loadDraft(any())).thenAnswer((_) async => CanvasDrawing(
        artworkId: DrawingRepository.globalDraftId,
        updatedAt: DateTime.now(),
      ));

      await tester.pumpAndSettle();

      // 1. Expand panel by selecting a tool
      await tester.tap(find.text('Brush'));
      await tester.pumpAndSettle();
      expect(find.text('Pencil'), findsOneWidget); // Expanded

      // 2. Simple tap on canvas
      final canvasFinder = find.byType(DrawingCanvas);
      await tester.tap(canvasFinder);
      await tester.pumpAndSettle();
      
      // Should STILL be expanded after a simple tap
      expect(find.text('Pencil'), findsOneWidget);

      // 3. Start a drag on canvas
      final center = tester.getCenter(canvasFinder);
      final gesture = await tester.createGesture(kind: PointerDeviceKind.touch);
      await gesture.down(center);
      await tester.pump(); // down
      
      // Move a bit
      await gesture.moveBy(const Offset(10, 10));
      await tester.pump(); // move triggers collapse
      
      // Wait for collapse animation (200ms)
      await tester.pump(const Duration(milliseconds: 200));
      await tester.pumpAndSettle();

      // Should be COLLAPSED
      expect(find.text('Pencil'), findsNothing);
      
      await gesture.up();
      await tester.pumpAndSettle();
    });

    testWidgets('Eraser panel auto-collapses on erase start', (tester) async {
      await tester.pumpWidget(createTestWidget());
      when(() => mockRepository.loadDraft(any())).thenAnswer((_) async => CanvasDrawing(
        artworkId: DrawingRepository.globalDraftId,
        updatedAt: DateTime.now(),
      ));
      await tester.pumpAndSettle();

      // Expand Eraser
      await tester.tap(find.text('Eraser'));
      await tester.pumpAndSettle();
      expect(find.text('Eraser Size'), findsOneWidget);

      // Drag on canvas
      final canvasFinder = find.byType(DrawingCanvas);
      final center = tester.getCenter(canvasFinder);
      final gesture = await tester.createGesture(kind: PointerDeviceKind.touch);
      await gesture.down(center);
      await tester.pump();
      
      // Scale gesture often needs more distance to trigger in tests
      await gesture.moveBy(const Offset(50, 50));
      await tester.pump(); // Trigger update
      
      await tester.pump(const Duration(milliseconds: 300)); // Wait for animation
      await tester.pumpAndSettle();

      expect(find.text('Eraser Size'), findsNothing);
      await gesture.up();
    });
  });
}
