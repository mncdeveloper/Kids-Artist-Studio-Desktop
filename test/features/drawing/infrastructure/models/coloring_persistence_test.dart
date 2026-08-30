import 'package:flutter_test/flutter_test.dart';
import 'package:kids_draw_pro/features/drawing/domain/entities/canvas_drawing.dart';
import 'package:kids_draw_pro/features/drawing/domain/entities/coloring_page.dart';
import 'package:kids_draw_pro/features/drawing/infrastructure/models/drawing_models.dart';

void main() {
  group('Coloring Persistence (Feature-07D-1)', () {
    test('ColoringPageStateModel round-trip to/from entity', () {
      final entity = ColoringPageState(
        pageId: 'animal_cat',
        regionColors: const {'head': 0xFFFF0000},
        updatedAt: DateTime(2026, 8, 18),
      );
      
      final model = ColoringPageStateModel.fromEntity(entity);
      final backToEntity = model.toEntity();
      
      expect(backToEntity.pageId, entity.pageId);
      expect(backToEntity.regionColors, entity.regionColors);
      expect(backToEntity.updatedAt, entity.updatedAt);
    });

    test('CanvasDrawingModel should handle null ColoringPageState (Backward Compatibility)', () {
      final canvas = CanvasDrawing(
        artworkId: 'test-123',
        updatedAt: DateTime.now(),
        elements: const [],
        coloringPageState: null,
      );
      
      final model = CanvasDrawingModel.fromEntity(canvas);
      final backToEntity = model.toEntity();
      
      expect(backToEntity.coloringPageState, isNull);
    });

    test('CanvasDrawingModel should persist ColoringPageState', () {
      final canvas = CanvasDrawing(
        artworkId: 'test-123',
        updatedAt: DateTime.now(),
        elements: const [],
        coloringPageState: const ColoringPageState(
          pageId: 'animal_cat',
          regionColors: {'head': 0xFFFF0000},
        ),
      );
      
      final model = CanvasDrawingModel.fromEntity(canvas);
      final backToEntity = model.toEntity();
      
      expect(backToEntity.coloringPageState, isNotNull);
      expect(backToEntity.coloringPageState!.pageId, 'animal_cat');
      expect(backToEntity.coloringPageState!.regionColors['head'], 0xFFFF0000);
    });
  });
}
