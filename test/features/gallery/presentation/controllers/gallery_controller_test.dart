import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:kids_draw_pro/app/providers/repository_providers.dart';
import 'package:kids_draw_pro/app/providers/service_providers.dart';
import 'package:kids_draw_pro/core/errors/failure.dart';
import 'package:kids_draw_pro/features/gallery/application/state/gallery_state.dart';
import 'package:kids_draw_pro/features/gallery/domain/entities/gallery_item.dart';
import 'package:kids_draw_pro/features/gallery/domain/repositories/gallery_repository.dart';
import 'package:kids_draw_pro/features/gallery/presentation/controllers/gallery_controller.dart';
import '../../../../support/support.dart';

class MockGalleryRepository extends Mock implements GalleryRepository {}

void main() {
  late MockGalleryRepository mockRepository;
  late FakeAnalyticsService fakeAnalytics;
  late ProviderContainer container;

  setUp(() {
    mockRepository = MockGalleryRepository();
    fakeAnalytics = FakeAnalyticsService();
  });

  ProviderContainer createContainer() {
    return createTestContainer(overrides: [
      RepositoryProviders.galleryRepository.overrideWithValue(mockRepository),
      ServiceProviders.analyticsService.overrideWithValue(fakeAnalytics),
    ]);
  }

  group('GalleryController (Feature-04 Phase 2)', () {
    final tItems = [
      GalleryItem(
        artworkId: 'art-1',
        title: 'Drawing 1',
        thumbnailPath: 'path1',
        updatedAt: DateTime(2026),
      ),
      GalleryItem(
        artworkId: 'art-2',
        title: 'Drawing 2',
        thumbnailPath: 'path2',
        updatedAt: DateTime(2026, 1, 2),
      ),
    ];

    test('initial state is loading and triggers load automatically', () async {
      when(() => mockRepository.getItems()).thenAnswer((_) async => []);

      container = createContainer();

      // Read to trigger build/microtask load
      final initialState = container.read(galleryControllerProvider);
      expect(initialState, GalleryState.initial());
      expect(initialState.isLoading, isTrue);
      
      // Wait for microtask
      await Future<void>.delayed(Duration.zero);

      verify(() => mockRepository.getItems()).called(1);
    });

    test('reaches success state and tracks analytics', () async {
      when(() => mockRepository.getItems()).thenAnswer((_) async => tItems);

      container = createContainer();
      
      // Wait for automatic load
      await container.read(galleryControllerProvider.notifier).load();

      final state = container.read(galleryControllerProvider);
      expect(state.items, tItems);
      expect(state.isLoading, isFalse);
      
      expect(
        fakeAnalytics.recorded.map((e) => e.name),
        contains(GalleryAnalyticsEvents.galleryOpened),
      );
    });

    test('surfaces failure and stops loading on error', () async {
      const tFailure = StorageFailure(message: 'load failed');
      when(() => mockRepository.getItems()).thenThrow(tFailure);

      container = createContainer();

      await container.read(galleryControllerProvider.notifier).load();

      final state = container.read(galleryControllerProvider);
      expect(state.isLoading, isFalse);
      expect(state.error, tFailure);
    });

    test('deleteArtwork removes item from state locally without reloading list', () async {
      when(() => mockRepository.getItems()).thenAnswer((_) async => tItems);
      when(() => mockRepository.removeItem(any())).thenAnswer((_) async {});

      container = createContainer();
      final controller = container.read(galleryControllerProvider.notifier);
      
      // Wait for automatic load
      await controller.load();
      expect(container.read(galleryControllerProvider).items.length, 2);

      // Perform deletion
      await controller.deleteArtwork('art-1');

      final state = container.read(galleryControllerProvider);
      expect(state.items.length, 1);
      expect(state.items.any((item) => item.artworkId == 'art-1'), isFalse);
      
      verify(() => mockRepository.removeItem('art-1')).called(1);
      
      // Verify getItems was only called once (during initial load)
      verify(() => mockRepository.getItems()).called(1);
    });

    test('trackArtworkOpened records event', () {
      container = createContainer();
      final controller = container.read(galleryControllerProvider.notifier);

      controller.trackArtworkOpened('art-123');

      expect(
        fakeAnalytics.recorded.any((e) => e.name == GalleryAnalyticsEvents.artworkOpened),
        isTrue,
      );
    });
  });
}
