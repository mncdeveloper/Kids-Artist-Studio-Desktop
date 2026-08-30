import 'dart:ui';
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
              Expanded(child: SizedBox()),
              DrawingToolbar(),
            ],
          ),
        ),
      ),
    );
  }

  group('Phase 4B: Adaptive Tool Panels UX', () {
    testWidgets('panel is collapsed by default', (tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      expect(find.text('Brush Options'), findsOneWidget);
      expect(find.text('Pencil'), findsNothing);
    });

    testWidgets('Selecting Brush tool auto-expands the panel', (tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Brush'));
      await tester.pumpAndSettle();

      expect(find.text('Pencil'), findsOneWidget);
    });

    testWidgets('Tapping toggle manually collapses/expands the panel', (tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Brush Options'));
      await tester.pumpAndSettle();
      expect(find.text('Pencil'), findsOneWidget);

      await tester.tap(find.text('Brush Options'));
      await tester.pumpAndSettle();
      expect(find.text('Pencil'), findsNothing);
    });

   group('Phase 4B.1: Auto Collapse on Drag', () {
    testWidgets('panel auto-collapses when drag begins on canvas', (tester) async {
        await tester.pumpWidget(
          ProviderScope(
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
          )
        );
        
        when(() => mockRepository.loadDraft(any())).thenAnswer((_) async => CanvasDrawing(
          artworkId: DrawingRepository.globalDraftId,
          updatedAt: DateTime.now(),
        ));
        await tester.pumpAndSettle();

        // 1. Expand panel
        await tester.tap(find.text('Brush'));
        await tester.pumpAndSettle();
        expect(find.text('Pencil'), findsOneWidget);

        // 2. Drag on canvas
        final canvasFinder = find.byType(DrawingCanvas);
        final center = tester.getCenter(canvasFinder);
        final gesture = await tester.createGesture(kind: PointerDeviceKind.touch);
        
        await gesture.down(center);
        await tester.pump();
        
        await gesture.moveBy(const Offset(20, 20));
        await tester.pump(); // Trigger collapse
        
        await tester.pump(const Duration(milliseconds: 300));
        await tester.pumpAndSettle();

        expect(find.text('Pencil'), findsNothing);
        await gesture.up();
      });
    });
  });
}
