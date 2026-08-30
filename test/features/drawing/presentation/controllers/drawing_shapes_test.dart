import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter/material.dart';

import 'package:kids_draw_pro/app/providers/repository_providers.dart';
import 'package:kids_draw_pro/features/drawing/application/state/drawing_state.dart';
import 'package:kids_draw_pro/features/drawing/domain/entities/canvas_drawing.dart';
import 'package:kids_draw_pro/features/drawing/domain/repositories/drawing_repository.dart';
import 'package:kids_draw_pro/features/drawing/presentation/controllers/drawing_controller.dart';
import '../../../../support/support.dart';

class MockDrawingRepository extends Mock implements DrawingRepository {}

void main() {
  late MockDrawingRepository mockRepository;
  late ProviderContainer container;

  setUpAll(() {
    registerFallbackValue(CanvasDrawing(
      artworkId: '',
      updatedAt: DateTime.now(),
    ));
  });

  setUp(() {
    mockRepository = MockDrawingRepository();
    when(() => mockRepository.getPreference(any())).thenAnswer((_) async => null);
    when(() => mockRepository.putPreference(any(), any())).thenAnswer((_) async {});
    container = createTestContainer(overrides: [
      RepositoryProviders.drawingRepository.overrideWithValue(mockRepository),
    ]);
  });

  group('Advanced Shapes Tool (Feature-05B)', () {
    test('can switch to shapes tool and select shape type', () {
      final controller = container.read(drawingControllerProvider.notifier);
      
      controller.setTool(DrawingTool.shapes);
      expect(container.read(drawingControllerProvider).selectedTool, DrawingTool.shapes);
      
      controller.setShape(ShapeType.star);
      expect(container.read(drawingControllerProvider).selectedShape, ShapeType.star);
    });

    test('updateActiveShape creates transient preview element', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.setTool(DrawingTool.shapes);
      controller.setShape(ShapeType.circle);
      
      controller.updateActiveShape(const Offset(10, 10), const Offset(50, 50));
      
      final state = container.read(drawingControllerProvider);
      expect(state.activeShape, isNotNull);
      expect(state.activeShape?.type, ShapeType.circle);
      expect(state.activeShape?.startX, 10);
      expect(state.activeShape?.endX, 50);
    });

    test('commitShape persists preview as real element and clears preview', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing('art-123');
      controller.setTool(DrawingTool.shapes);
      controller.setShape(ShapeType.rectangle);
      
      controller.updateActiveShape(const Offset(0, 0), const Offset(100, 100));
      controller.commitShape();
      
      final state = container.read(drawingControllerProvider);
      expect(state.activeShape, isNull);
      expect(state.canvas?.elements.length, 1);
      expect(state.canvas?.elements.first, isA<ShapeElement>());
      expect((state.canvas?.elements.first as ShapeElement).type, ShapeType.rectangle);
      expect(state.isDirty, isTrue);
    });

    test('undo removes committed shape', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing('art-123');
      controller.setTool(DrawingTool.shapes);
      
      controller.updateActiveShape(Offset.zero, const Offset(10, 10));
      controller.commitShape();
      expect(container.read(drawingControllerProvider).canvas?.elements.length, 1);
      
      controller.undo();
      expect(container.read(drawingControllerProvider).canvas?.elements, isEmpty);
    });

    test('redo restores committed shape', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing('art-123');
      controller.setTool(DrawingTool.shapes);
      
      controller.updateActiveShape(Offset.zero, const Offset(10, 10));
      controller.commitShape();
      controller.undo();
      controller.redo();
      
      expect(container.read(drawingControllerProvider).canvas?.elements.length, 1);
    });
  });
}
