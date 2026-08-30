import 'dart:async';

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
    container = createTestContainer(overrides: [
      RepositoryProviders.drawingRepository.overrideWithValue(mockDrawingRepo),
      RepositoryProviders.galleryRepository.overrideWithValue(mockGalleryRepo),
      ServiceProviders.analyticsService.overrideWithValue(FakeAnalyticsService()),
    ]);
  });

  group('Draw <-> Gallery Integration (Updated for Elements)', () {
    test('saveDrawing persists elements and creates Gallery metadata', () async {
      final artworkId = DrawingRepository.globalDraftId;
      final drawing = CanvasDrawing(
        artworkId: artworkId,
        updatedAt: DateTime.now(),
        elements: const [],
      );
      
      when(() => mockDrawingRepo.loadDraft(any())).thenAnswer((_) async => drawing);
      when(() => mockDrawingRepo.saveStrokes(any())).thenAnswer((_) async {});
      when(() => mockGalleryRepo.addItem(any())).thenAnswer((_) async {});
      when(() => mockGalleryRepo.getItems()).thenAnswer((_) async => []);

      final controller = container.read(drawingControllerProvider.notifier);
      await controller.loadDrawing();
      
      // Act
      await controller.saveDrawing();

      // Assert
      // Verify elements persisted
      verify(() => mockDrawingRepo.saveStrokes(any())).called(1);
      
      // Verify gallery item created with auto-title
      final capturedItem = verify(() => mockGalleryRepo.addItem(captureAny())).captured.first as GalleryItem;
      expect(capturedItem.title, 'Picture 1');
      expect(capturedItem.artworkId, isNot(DrawingRepository.globalDraftId));
    });
  });
}
