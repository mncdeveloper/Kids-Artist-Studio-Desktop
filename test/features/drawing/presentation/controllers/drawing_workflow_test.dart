import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:kids_draw_pro/app/providers/repository_providers.dart';
import 'package:kids_draw_pro/features/drawing/domain/entities/canvas_drawing.dart';
import 'package:kids_draw_pro/features/drawing/domain/repositories/drawing_repository.dart';
import 'package:kids_draw_pro/features/drawing/presentation/controllers/drawing_controller.dart';
import 'package:kids_draw_pro/features/gallery/domain/entities/gallery_item.dart';
import 'package:kids_draw_pro/features/gallery/domain/repositories/gallery_repository.dart';
import '../../../../support/support.dart';

class MockDrawingRepository extends Mock implements DrawingRepository {}
class MockGalleryRepository extends Mock implements GalleryRepository {}

void main() {
  late MockDrawingRepository mockDrawingRepo;
  late MockGalleryRepository mockGalleryRepo;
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
    mockDrawingRepo = MockDrawingRepository();
    mockGalleryRepo = MockGalleryRepository();
    when(() => mockDrawingRepo.getPreference(any())).thenAnswer((_) async => null);
    when(() => mockDrawingRepo.putPreference(any(), any())).thenAnswer((_) async {});
    when(() => mockDrawingRepo.deleteDraft(any())).thenAnswer((_) async {});
    container = createTestContainer(overrides: [
      RepositoryProviders.drawingRepository.overrideWithValue(mockDrawingRepo),
      RepositoryProviders.galleryRepository.overrideWithValue(mockGalleryRepo),
    ]);
  });

  group('Draft vs Gallery Workflow (Phase 2 - Updated for Feature-05B)', () {
    test('isDirty is false on load and true after first stroke', () async {
      when(() => mockDrawingRepo.loadDraft(any())).thenAnswer((_) async => CanvasDrawing(
        artworkId: DrawingRepository.globalDraftId,
        updatedAt: DateTime.now(),
      ));

      final controller = container.read(drawingControllerProvider.notifier);
      await controller.loadDrawing();

      expect(container.read(drawingControllerProvider).isDirty, isFalse);

      controller.addStroke(const StrokeElement(
        id: '1', color: 0, size: 0, tool: 'brush', points: [0,0], isEraser: false,
      ));

      expect(container.read(drawingControllerProvider).isDirty, isTrue);
    });

    test('loadDrawing without ID defaults to global_draft', () async {
      when(() => mockDrawingRepo.loadDraft(DrawingRepository.globalDraftId))
          .thenAnswer((_) async => CanvasDrawing(
            artworkId: DrawingRepository.globalDraftId,
            updatedAt: DateTime.now(),
          ));

      await container.read(drawingControllerProvider.notifier).loadDrawing();

      verify(() => mockDrawingRepo.loadDraft(DrawingRepository.globalDraftId)).called(1);
    });

    test('saveAsNew creates a "Picture N" Gallery item', () async {
      when(() => mockDrawingRepo.saveStrokes(any())).thenAnswer((_) async {});
      when(() => mockGalleryRepo.getItems()).thenAnswer((_) async => []);
      when(() => mockGalleryRepo.addItem(any())).thenAnswer((_) async {});

      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing('some-id');
      
      await controller.saveAsNew();

      final capturedItem = verify(() => mockGalleryRepo.addItem(captureAny())).captured.first as GalleryItem;
      expect(capturedItem.title, 'Picture 1');
      expect(container.read(drawingControllerProvider).isDirty, isFalse);
    });

    test('updateDrawing replaces existing Gallery item', () async {
      final tId = 'existing-art';
      when(() => mockDrawingRepo.saveStrokes(any())).thenAnswer((_) async {});
      when(() => mockGalleryRepo.getItemById(tId)).thenAnswer((_) async => GalleryItem(
        artworkId: tId, title: 'My Masterpiece', thumbnailPath: '', updatedAt: DateTime(2026),
      ));
      when(() => mockGalleryRepo.updateItem(any())).thenAnswer((_) async {});

      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing(tId, originalArtworkId: tId);
      
      await controller.updateDrawing();

      verify(() => mockDrawingRepo.saveStrokes(any())).called(1);
      verify(() => mockGalleryRepo.updateItem(any())).called(1);
      expect(container.read(drawingControllerProvider).isDirty, isFalse);
    });

    test('loadDrawing restores originalArtworkId from global_draft sourceArtworkId', () async {
      final tSourceId = 'orig-art-123';
      when(() => mockDrawingRepo.loadDraft(DrawingRepository.globalDraftId))
          .thenAnswer((_) async => CanvasDrawing(
            artworkId: DrawingRepository.globalDraftId,
            sourceArtworkId: tSourceId,
            updatedAt: DateTime.now(),
          ));

      final controller = container.read(drawingControllerProvider.notifier);
      await controller.loadDrawing();

      final state = container.read(drawingControllerProvider);
      expect(state.originalArtworkId, tSourceId);
    });

    test('saveAsNew switches context to new artwork ID and updates sourceId', () async {
      when(() => mockDrawingRepo.saveStrokes(any())).thenAnswer((_) async {});
      when(() => mockGalleryRepo.getItems()).thenAnswer((_) async => []);
      when(() => mockGalleryRepo.addItem(any())).thenAnswer((_) async {});

      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing('old-id');
      
      await controller.saveAsNew();

      final state = container.read(drawingControllerProvider);
      expect(state.originalArtworkId, isNotNull);
      expect(state.originalArtworkId, isNot('old-id'));
      expect(state.canvas?.artworkId, state.originalArtworkId);
      expect(state.canvas?.sourceArtworkId, state.originalArtworkId);
    });

    test('new draft (no original) restores with originalArtworkId = null', () async {
      when(() => mockDrawingRepo.loadDraft(DrawingRepository.globalDraftId))
          .thenAnswer((_) async => CanvasDrawing(
            artworkId: DrawingRepository.globalDraftId,
            sourceArtworkId: null,
            updatedAt: DateTime.now(),
          ));

      await container.read(drawingControllerProvider.notifier).loadDrawing();

      expect(container.read(drawingControllerProvider).originalArtworkId, isNull);
    });
  });
}
