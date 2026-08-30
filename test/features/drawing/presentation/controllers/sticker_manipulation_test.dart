import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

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

  group('Sticker Manipulation (Feature-06C)', () {
    test('findStickerAt detects sticker correctly with child-friendly padding', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing('art-123');
      controller.setTool(DrawingTool.stickers);
      controller.setSticker('stk_puppy');
      
      // Place at 100, 100. Size is 80. Radius is 40.
      controller.addSticker(const Offset(100, 100));
      
      // Direct hit
      expect(controller.findStickerAt(const Offset(100, 100)), isNotNull);
      // Edge hit (within 40 + 10 padding)
      expect(controller.findStickerAt(const Offset(145, 100)), isNotNull);
      // Miss
      expect(controller.findStickerAt(const Offset(160, 100)), isNull);
    });

    test('updateStickerTransform updates transient state without committing to undo stack', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing('art-123');
      controller.addSticker(const Offset(100, 100));
      final stickerId = container.read(drawingControllerProvider).canvas!.elements.first.id;
      
      // Before: 1 element in undo stack (the initial empty state doesn't count if we use _updateElements)
      // Actually _updateElements adds to stack. So we have 1 (placement).
      expect(container.read(drawingControllerProvider).undoStack.length, 2); 

      controller.updateStickerTransform(stickerId, x: 200, y: 200, scale: 1.5, rotation: 0.5);
      
      final state = container.read(drawingControllerProvider);
      final sticker = state.canvas!.elements.first as StickerElement;
      expect(sticker.x, 200);
      expect(sticker.scale, 1.5);
      
      // Undo stack should NOT grow
      expect(state.undoStack.length, 2);
    });

    test('commitManipulation adds current state to undo stack', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing('art-123');
      controller.addSticker(const Offset(100, 100));
      final stickerId = container.read(drawingControllerProvider).canvas!.elements.first.id;
      
      controller.updateStickerTransform(stickerId, x: 200);
      controller.commitManipulation();
      
      final state = container.read(drawingControllerProvider);
      expect(state.undoStack.length, 3); // Empty -> Place -> Move
      
      controller.undo();
      final undoneSticker = container.read(drawingControllerProvider).canvas!.elements.first as StickerElement;
      expect(undoneSticker.x, 100);
    });

    test('duplicateSticker creates new element and selects it', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing('art-123');
      controller.addSticker(const Offset(100, 100));
      final originalId = container.read(drawingControllerProvider).canvas!.elements.first.id;
      
      controller.duplicateSticker(originalId);
      
      final state = container.read(drawingControllerProvider);
      expect(state.canvas!.elements.length, 2);
      expect(state.selectedElementId, isNot(originalId));
      expect(state.selectedElementId, isNotNull);
      
      final duplicate = state.canvas!.elements.last as StickerElement;
      expect(duplicate.x, 120);
      expect(duplicate.stickerId, 'stk_puppy');
    });

    test('deleteElement removes sticker and clears selection', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing('art-123');
      controller.addSticker(const Offset(100, 100));
      final stickerId = container.read(drawingControllerProvider).canvas!.elements.first.id;
      controller.selectElement(stickerId);
      
      controller.deleteElement(stickerId);
      
      final state = container.read(drawingControllerProvider);
      expect(state.canvas!.elements, isEmpty);
      expect(state.selectedElementId, isNull);
    });

    test('scale is clamped between 0.4 and 3.0', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing('art-123');
      controller.addSticker(const Offset(100, 100));
      final stickerId = container.read(drawingControllerProvider).canvas!.elements.first.id;
      
      controller.updateStickerTransform(stickerId, scale: 0.1);
      expect((container.read(drawingControllerProvider).canvas!.elements.first as StickerElement).scale, 0.4);
      
      controller.updateStickerTransform(stickerId, scale: 5.0);
      expect((container.read(drawingControllerProvider).canvas!.elements.first as StickerElement).scale, 3.0);
    });
  });
}
