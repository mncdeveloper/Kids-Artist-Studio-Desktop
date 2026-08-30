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

  group('Sticker Tool (Feature-06B)', () {
    test('can switch to sticker tool and select sticker ID', () {
      final controller = container.read(drawingControllerProvider.notifier);
      
      controller.setTool(DrawingTool.stickers);
      expect(container.read(drawingControllerProvider).selectedTool, DrawingTool.stickers);
      
      controller.setSticker('stk_rainbow');
      expect(container.read(drawingControllerProvider).selectedStickerId, 'stk_rainbow');
    });

    test('addSticker creates sticker element at specific position', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing('art-123');
      controller.setTool(DrawingTool.stickers);
      controller.setSticker('stk_puppy');
      
      controller.addSticker(const Offset(150, 150));
      
      final state = container.read(drawingControllerProvider);
      expect(state.canvas?.elements.length, 1);
      expect(state.canvas?.elements.first, isA<StickerElement>());
      
      final sticker = state.canvas?.elements.first as StickerElement;
      expect(sticker.stickerId, 'stk_puppy');
      expect(sticker.x, 150);
      expect(sticker.y, 150);
      expect(sticker.scale, 1.0);
      expect(sticker.rotation, 0.0);
      expect(state.isDirty, isTrue);
    });

    test('can select and place a sticker from the Space Pack', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing('art-123');
      controller.setTool(DrawingTool.stickers);
      
      // Select Alien from Space Pack
      controller.setSticker('stk_spc_alien');
      controller.addSticker(const Offset(50, 50));
      
      final sticker = container.read(drawingControllerProvider).canvas!.elements.first as StickerElement;
      expect(sticker.stickerId, 'stk_spc_alien');
    });

    test('undo removes placed sticker', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing('art-123');
      controller.setTool(DrawingTool.stickers);
      
      controller.addSticker(Offset.zero);
      expect(container.read(drawingControllerProvider).canvas?.elements.length, 1);
      
      controller.undo();
      expect(container.read(drawingControllerProvider).canvas?.elements, isEmpty);
    });

    test('redo restores placed sticker', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing('art-123');
      controller.setTool(DrawingTool.stickers);
      
      controller.addSticker(Offset.zero);
      controller.undo();
      controller.redo();
      
      expect(container.read(drawingControllerProvider).canvas?.elements.length, 1);
      expect(container.read(drawingControllerProvider).canvas?.elements.first, isA<StickerElement>());
    });

    test('selectedStickerPackId updates when setStickerPack is called', () {
      final controller = container.read(drawingControllerProvider.notifier);
      
      controller.setStickerPack('space');
      expect(container.read(drawingControllerProvider).selectedStickerPackId, 'space');
      
      controller.setStickerPack('dinosaur');
      expect(container.read(drawingControllerProvider).selectedStickerPackId, 'dinosaur');
    });

    test('initial state has favorites pack selected', () {
      expect(container.read(drawingControllerProvider).selectedStickerPackId, 'favorites');
    });
  });
}
