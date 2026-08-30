import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:kids_draw_pro/app/providers/repository_providers.dart';
import 'package:kids_draw_pro/app/providers/service_providers.dart';
import 'package:kids_draw_pro/features/drawing/domain/entities/canvas_drawing.dart';
import 'package:kids_draw_pro/features/drawing/domain/repositories/drawing_repository.dart';
import 'package:kids_draw_pro/features/drawing/presentation/controllers/drawing_controller.dart';
import 'package:kids_draw_pro/features/gallery/domain/entities/gallery_item.dart';
import 'package:kids_draw_pro/features/gallery/domain/repositories/gallery_repository.dart';
import '../../../../support/support.dart';

class MockDrawingRepository extends Mock implements DrawingRepository {}
class MockGalleryRepository extends Mock implements GalleryRepository {}

void main() {
  late MockDrawingRepository mockRepository;
  late MockGalleryRepository mockGalleryRepository;
  late FakeAnalyticsService fakeAnalytics;
  late ProviderContainer container;

  const tArtworkId = 'test-artwork-123';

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
    mockGalleryRepository = MockGalleryRepository();
    fakeAnalytics = FakeAnalyticsService();
    
    when(() => mockRepository.getPreference(any())).thenAnswer((_) async => null);
    when(() => mockRepository.putPreference(any(), any())).thenAnswer((_) async {});
    when(() => mockRepository.saveStrokes(any())).thenAnswer((_) async {});
    
    when(() => mockGalleryRepository.getItemById(any())).thenThrow(Exception());
    when(() => mockGalleryRepository.addItem(any())).thenAnswer((_) async {});
    when(() => mockGalleryRepository.updateItem(any())).thenAnswer((_) async {});
    when(() => mockGalleryRepository.getItems()).thenAnswer((_) async => []);

    container = createTestContainer(overrides: [
      RepositoryProviders.drawingRepository.overrideWithValue(mockRepository),
      RepositoryProviders.galleryRepository.overrideWithValue(mockGalleryRepository),
      ServiceProviders.analyticsService.overrideWithValue(fakeAnalytics),
    ]);
  });

  group('DrawingController (Feature-03 Phase 2 - Updated for Elements)', () {
    test('initial state has default color and size', () async {
      final state = container.read(drawingControllerProvider);
      expect(state.selectedColor, 0xFF000000);
      expect(state.selectedSize, 4.0);
      
      // Wait for lazy pref loading
      await Future<void>.delayed(Duration.zero);
      expect(container.read(drawingControllerProvider).isLoading, isFalse);
    });

    test('createNewDrawing initializes and tracks analytics', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing(tArtworkId);
      
      final state = container.read(drawingControllerProvider);
      expect(state.canvas?.artworkId, tArtworkId);
      expect(state.canvas?.elements, isEmpty);
      expect(fakeAnalytics.recorded.any((e) => e.name == 'drawing_started'), isTrue);
    });

    test('addStroke requires color and size', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing(tArtworkId);
      
      final stroke = StrokeElement(
        id: 's1', 
        color: 0xFFFF0000,
        size: 5.0,
        tool: 'brush', 
        points: const [0, 0],
        isEraser: false,
      );
      controller.addStroke(stroke);
      
      final state = container.read(drawingControllerProvider);
      expect(state.canvas?.elements, [stroke]);
    });

    test('setTool, setBrushType and setCustomColor updates state', () {
      final controller = container.read(drawingControllerProvider.notifier);
      
      controller.setTool(DrawingTool.eraser);
      expect(container.read(drawingControllerProvider).selectedTool, DrawingTool.eraser);
      
      controller.setBrushType(BrushType.neon);
      expect(container.read(drawingControllerProvider).selectedBrushType, BrushType.neon);
      
      controller.setCustomColor(0xFFFF00FF);
      expect(container.read(drawingControllerProvider).customColor, 0xFFFF00FF);
      expect(container.read(drawingControllerProvider).selectedColor, 0xFFFF00FF);
    });

    test('deleteStroke removes element and participates in undo', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing(tArtworkId);
      
      final s1 = StrokeElement(id: 's1', tool: 'brush', points: const [0, 0], color: 0, size: 0, isEraser: false);
      controller.addStroke(s1);
      expect(container.read(drawingControllerProvider).canvas?.elements.length, 1);
      
      controller.deleteStroke('s1');
      expect(container.read(drawingControllerProvider).canvas?.elements.length, 0);
      
      controller.undo();
      expect(container.read(drawingControllerProvider).canvas?.elements.length, 1);
    });

    test('setColor and setSize update state and track analytics', () async {
      final controller = container.read(drawingControllerProvider.notifier);
      
      controller.setColor(0xFFFF0000);
      expect(container.read(drawingControllerProvider).selectedColor, 0xFFFF0000);
      
      controller.setSize(10.0);
      expect(container.read(drawingControllerProvider).selectedSize, 10.0);
      
      // Give some time for async analytics (microtasks)
      await Future<void>.delayed(const Duration(milliseconds: 10));
      
      expect(fakeAnalytics.recorded.any((e) => e.name == 'drawing_color_changed'), isTrue);
      expect(fakeAnalytics.recorded.any((e) => e.name == 'drawing_brush_size_changed'), isTrue);
    });

    test('undo and redo track analytics', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing(tArtworkId);
      controller.addStroke(StrokeElement(id: '1', color: 0, size: 0, tool: 'brush', points: const [0,0]));
      
      controller.undo();
      expect(fakeAnalytics.recorded.any((e) => e.name == 'drawing_undo'), isTrue);
      
      controller.redo();
      expect(fakeAnalytics.recorded.any((e) => e.name == 'drawing_redo'), isTrue);
    });

    test('clearCanvas tracks analytics', () async {
      when(() => mockRepository.deleteDraft(any())).thenAnswer((_) async {});
      
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing(tArtworkId);
      controller.clearCanvas();
      
      expect(fakeAnalytics.recorded.any((e) => e.name == 'drawing_cleared'), isTrue);
    });
  });
}
