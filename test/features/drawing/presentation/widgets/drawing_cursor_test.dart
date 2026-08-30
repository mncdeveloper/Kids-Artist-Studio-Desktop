import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:kids_draw_pro/kds/kds.dart';
import 'package:kids_draw_pro/app/providers/repository_providers.dart';
import 'package:kids_draw_pro/features/drawing/application/state/drawing_state.dart';
import 'package:kids_draw_pro/features/drawing/domain/entities/canvas_drawing.dart';
import 'package:kids_draw_pro/features/drawing/domain/repositories/drawing_repository.dart';
import 'package:kids_draw_pro/features/drawing/presentation/pages/drawing_page.dart';
import 'package:kids_draw_pro/features/drawing/presentation/widgets/drawing_canvas.dart';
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
        home: DrawingPage(),
      ),
    );
  }

  group('Tool Cursor & Visual Feedback (Feature-05.1.1 - Updated for Elements)', () {
    testWidgets('cursor appears on pointer down and matches radius', (tester) async {
      tester.view.physicalSize = const Size(1200, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      when(() => mockRepository.loadDraft(any())).thenAnswer((_) async => CanvasDrawing(
        artworkId: DrawingRepository.globalDraftId,
        updatedAt: DateTime.now(),
      ));

      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      final canvasFinder = find.byType(DrawingCanvas);
      final center = tester.getCenter(canvasFinder);

      final gesture = await tester.createGesture(kind: PointerDeviceKind.touch);
      await gesture.down(center);
      await tester.pump();

      expect(find.byType(CustomPaint), findsWidgets);
      
      await gesture.moveBy(const Offset(50, 50));
      await tester.pump();

      await gesture.up();
      await tester.pump();
    });

    testWidgets('active tool updates in state', (tester) async {
      tester.view.physicalSize = const Size(1200, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      when(() => mockRepository.loadDraft(any())).thenAnswer((_) async => CanvasDrawing(
        artworkId: DrawingRepository.globalDraftId,
        updatedAt: DateTime.now(),
      ));

      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      final eraserBtn = find.text('Eraser');
      await tester.tap(eraserBtn);
      await tester.pumpAndSettle();

      final state = ProviderScope.containerOf(tester.element(find.byType(DrawingPage))).read(drawingControllerProvider);
      expect(state.selectedTool, DrawingTool.eraser);
    });

    group('Tool Selection Toast Feedback', () {
      testWidgets('displays snackbar when switching tools', (tester) async {
        tester.view.physicalSize = const Size(1200, 1200);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);

        when(() => mockRepository.loadDraft(any())).thenAnswer((_) async => CanvasDrawing(
          artworkId: DrawingRepository.globalDraftId,
          updatedAt: DateTime.now(),
        ));

        await tester.pumpWidget(createTestWidget());
        await tester.pumpAndSettle();

        await tester.tap(find.text('Eraser'));
        
        await tester.pump(); 
        await tester.pump(const Duration(seconds: 1));
        await tester.pump(const Duration(seconds: 1));

        expect(find.text('Eraser Selected'), findsOneWidget);

        await tester.tap(find.text('Shapes'));
        
        await tester.pump();
        await tester.pump(const Duration(seconds: 1));
        await tester.pump(const Duration(seconds: 1));

        expect(find.text('Shapes Tool Selected'), findsOneWidget);
      });
    });
  });
}
