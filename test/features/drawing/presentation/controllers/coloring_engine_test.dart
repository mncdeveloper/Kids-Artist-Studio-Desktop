import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:kids_draw_pro/app/providers/repository_providers.dart';
import 'package:kids_draw_pro/features/drawing/application/state/coloring_state.dart';
import 'package:kids_draw_pro/features/drawing/domain/entities/canvas_drawing.dart';
import 'package:kids_draw_pro/features/drawing/domain/repositories/drawing_repository.dart';
import 'package:kids_draw_pro/features/drawing/presentation/controllers/coloring_controller.dart';
import 'package:kids_draw_pro/features/gallery/domain/entities/gallery_item.dart';
import 'package:kids_draw_pro/features/gallery/domain/repositories/gallery_repository.dart';
import '../../../../support/support.dart';

class MockDrawingRepository extends Mock implements DrawingRepository {}
class MockGalleryRepository extends Mock implements GalleryRepository {}

void main() {
  late MockDrawingRepository mockRepository;
  late MockGalleryRepository mockGalleryRepository;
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
    mockGalleryRepository = MockGalleryRepository();
    
    when(() => mockRepository.loadStrokes(any())).thenThrow(Exception('Not found'));
    when(() => mockRepository.saveStrokes(any())).thenAnswer((_) async {});
    
    when(() => mockGalleryRepository.getItemById(any())).thenThrow(Exception('Not found'));
    when(() => mockGalleryRepository.addItem(any())).thenAnswer((_) async {});
    when(() => mockGalleryRepository.updateItem(any())).thenAnswer((_) async {});

    container = createTestContainer(overrides: [
      RepositoryProviders.drawingRepository.overrideWithValue(mockRepository),
      RepositoryProviders.galleryRepository.overrideWithValue(mockGalleryRepository),
    ]);
  });

  group('Interactive Coloring Engine (Feature-07D-3)', () {
    Future<ColoringState> waitForLoad(String pageId) async {
      final controller = container.read(coloringControllerProvider(pageId).notifier);
      
      int attempts = 0;
      while (container.read(coloringControllerProvider(pageId)).isLoading && attempts < 10) {
        await Future.delayed(const Duration(milliseconds: 10));
        attempts++;
      }
      return container.read(coloringControllerProvider(pageId));
    }

    test('initialization creates fresh coloring state if no save exists', () async {
      final state = await waitForLoad('001');
      
      expect(state.isLoading, isFalse);
      expect(state.definition!.id, '001');
      expect(state.pageState!.regionColors, isEmpty);
    });

    test('fillRegion updates state and pushes to undo stack', () async {
      await waitForLoad('001');
      final controller = container.read(coloringControllerProvider('001').notifier);
      
      controller.setSelectedColor(0xFFFF0000); // Red
      controller.fillRegion('region_100_100');
      
      final state = container.read(coloringControllerProvider('001'));
      expect(state.pageState!.regionColors['region_100_100'], 0xFFFF0000);
      expect(state.undoStack.length, 2);
    });

    test('undo/redo restores region colors', () async {
      await waitForLoad('001');
      final controller = container.read(coloringControllerProvider('001').notifier);
      
      controller.setSelectedColor(0xFFFF0000);
      controller.fillRegion('region_100_100');
      expect(container.read(coloringControllerProvider('001')).pageState!.regionColors['region_100_100'], 0xFFFF0000);
      
      controller.undo();
      expect(container.read(coloringControllerProvider('001')).pageState!.regionColors['region_100_100'], isNull);
      
      controller.redo();
      expect(container.read(coloringControllerProvider('001')).pageState!.regionColors['region_100_100'], 0xFFFF0000);
    });

    test('reset clears all user colors', () async {
      await waitForLoad('001');
      final controller = container.read(coloringControllerProvider('001').notifier);
      
      controller.fillRegion('region_100_100');
      controller.fillRegion('region_200_200');
      
      controller.reset();
      
      final state = container.read(coloringControllerProvider('001'));
      expect(state.pageState!.regionColors, isEmpty);
      expect(state.undoStack.length, 1);
    });

    test('different pages maintain independent states', () async {
      await waitForLoad('001');
      await waitForLoad('046');
      
      final catCtrl = container.read(coloringControllerProvider('001').notifier);
      catCtrl.setSelectedColor(0xFFFF0000);
      catCtrl.fillRegion('region_100_100');
      
      final flowerState = container.read(coloringControllerProvider('046'));
      expect(flowerState.pageState!.regionColors, isEmpty);
    });
  });
}
