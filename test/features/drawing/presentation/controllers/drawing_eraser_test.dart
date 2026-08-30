import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter/material.dart';

import 'package:kids_draw_pro/app/providers/repository_providers.dart';
import 'package:kids_draw_pro/features/drawing/application/state/drawing_state.dart';
import 'package:kids_draw_pro/features/drawing/domain/entities/canvas_drawing.dart';
import 'package:kids_draw_pro/features/drawing/domain/repositories/drawing_repository.dart';
import 'package:kids_draw_pro/features/gallery/domain/entities/gallery_item.dart';
import 'package:kids_draw_pro/features/gallery/domain/repositories/gallery_repository.dart';
import 'package:kids_draw_pro/features/drawing/presentation/controllers/drawing_controller.dart';
import '../../../../support/support.dart';

class MockDrawingRepository extends Mock implements DrawingRepository {}
class MockGalleryRepository extends Mock implements GalleryRepository {}

void main() {
  late MockDrawingRepository mockRepository;
  late ProviderContainer container;

  setUpAll(() {
    registerFallbackValue(CanvasDrawing(
      artworkId: '',
      updatedAt: DateTime.now(),
    ));
    registerFallbackValue(GalleryItem(
      artworkId: '',
      title: '',
      thumbnailPath: '',
      updatedAt: DateTime.now(),
    ));
  });

  setUp(() {
    mockRepository = MockDrawingRepository();
    final mockGalleryRepo = MockGalleryRepository();
    when(() => mockRepository.getPreference(any())).thenAnswer((_) async => null);
    when(() => mockRepository.putPreference(any(), any())).thenAnswer((_) async {});
    when(() => mockRepository.deleteDraft(any())).thenAnswer((_) async {});
    when(() => mockGalleryRepo.getItems()).thenAnswer((_) async => []);
    when(() => mockGalleryRepo.addItem(any())).thenAnswer((_) async {});
    
    container = createTestContainer(overrides: [
      RepositoryProviders.drawingRepository.overrideWithValue(mockRepository),
      RepositoryProviders.galleryRepository.overrideWithValue(mockGalleryRepo),
    ]);
  });

  group('Professional Eraser Tool (Feature-05.1)', () {
    test('starts with brush tool by default', () {
      expect(container.read(drawingControllerProvider).selectedTool, DrawingTool.brush);
    });

    test('switching to eraser tool updates state', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.setTool(DrawingTool.eraser);
      expect(container.read(drawingControllerProvider).selectedTool, DrawingTool.eraser);
    });

    test('erasing a stroke by ID removes it from canvas', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing('art-123');
      
      final stroke = StrokeElement(
        id: 's1', 
        tool: 'brush', 
        points: const [10, 10, 20, 20], 
        color: 0, 
        size: 5
      );
      controller.addStroke(stroke);
      expect(container.read(drawingControllerProvider).canvas?.elements.length, 1);

      controller.deleteStroke('s1');
      expect(container.read(drawingControllerProvider).canvas?.elements.length, 0);
      expect(container.read(drawingControllerProvider).isDirty, isTrue);
    });

    test('undo restores an erased stroke', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing('art-123');
      
      final stroke = StrokeElement(id: 's1', tool: 'brush', points: const [0, 0], color: 0, size: 0);
      controller.addStroke(stroke);
      
      controller.deleteStroke('s1');
      expect(container.read(drawingControllerProvider).canvas?.elements, isEmpty);

      controller.undo();
      expect(container.read(drawingControllerProvider).canvas?.elements.length, 1);
      expect(container.read(drawingControllerProvider).canvas?.elements.first.id, 's1');
    });

    test('applyEraser splits a stroke in the middle', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing('art-123');
      
      // Horizontal line from 0,50 to 100,50
      final stroke = StrokeElement(
        id: 's1', 
        tool: 'brush', 
        points: const [0, 50, 25, 50, 50, 50, 75, 50, 100, 50], 
        color: 0, 
        size: 5
      );
      controller.addStroke(stroke);
      expect(container.read(drawingControllerProvider).canvas?.elements.length, 1);

      // Erase at center 50,50 with radius 10 (hits point 50,50)
      controller.applyEraser(const Offset(50, 50), 10);
      
      final state = container.read(drawingControllerProvider);
      // Expect 2 strokes: [0,50, 25,50] and [75,50, 100,50]
      expect(state.canvas?.elements.length, 2);
      expect((state.canvas?.elements[0] as StrokeElement).points, [0.0, 50.0, 25.0, 50.0]);
      expect((state.canvas?.elements[1] as StrokeElement).points, [75.0, 50.0, 100.0, 50.0]);
      expect(state.isDirty, isTrue);
    });

    test('applyEraser trims the start of a stroke', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing('art-123');
      
      final stroke = StrokeElement(
        id: 's1', tool: 'brush', points: const [0, 0, 10, 10, 20, 20], color: 0, size: 5
      );
      controller.addStroke(stroke);

      // Erase 0,0
      controller.applyEraser(Offset.zero, 5);
      
      final state = container.read(drawingControllerProvider);
      expect(state.canvas?.elements.length, 1);
      expect((state.canvas?.elements.first as StrokeElement).points, [10.0, 10.0, 20.0, 20.0]);
    });

    test('applyEraser trims the end of a stroke', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing('art-123');
      
      final stroke = StrokeElement(
        id: 's1', tool: 'brush', points: const [0, 0, 10, 10, 20, 20], color: 0, size: 5
      );
      controller.addStroke(stroke);

      // Erase 20,20
      controller.applyEraser(const Offset(20, 20), 5);
      
      final state = container.read(drawingControllerProvider);
      expect(state.canvas?.elements.length, 1);
      expect((state.canvas?.elements.first as StrokeElement).points, [0.0, 0.0, 10.0, 10.0]);
    });

    test('persistence after partial erase works', () async {
      when(() => mockRepository.saveStrokes(any())).thenAnswer((_) async {});
      
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing('art-123');
      
      controller.addStroke(const StrokeElement(
        id: 's1', tool: 'brush', points: [0,0, 10,10, 20,20], color: 0, size: 5
      ));
      
      controller.applyEraser(Offset.zero, 5); // Trims start
      
      await controller.saveAsNew();
      
      verify(() => mockRepository.saveStrokes(any())).called(1);
    });
  });
}
