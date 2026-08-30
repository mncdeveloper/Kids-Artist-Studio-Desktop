import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:kids_draw_pro/app/providers/repository_providers.dart';
import 'package:kids_draw_pro/app/providers/service_providers.dart';
import 'package:kids_draw_pro/core/errors/failure.dart';
import 'package:kids_draw_pro/features/gallery/domain/entities/gallery_item.dart';
import 'package:kids_draw_pro/features/gallery/domain/repositories/gallery_repository.dart';
import 'package:kids_draw_pro/features/studio/application/state/studio_state.dart';
import 'package:kids_draw_pro/features/studio/domain/entities/studio_greeting.dart';
import 'package:kids_draw_pro/features/studio/domain/repositories/studio_repository.dart';
import 'package:kids_draw_pro/features/studio/presentation/controllers/studio_controller.dart';
import '../../../../support/support.dart';

class MockStudioRepository extends Mock implements StudioRepository {}
class MockGalleryRepository extends Mock implements GalleryRepository {}

void main() {
  late MockStudioRepository mockStudioRepo;
  late MockGalleryRepository mockGalleryRepo;
  late FakeAnalyticsService fakeAnalytics;
  late ProviderContainer container;

  setUp(() {
    mockStudioRepo = MockStudioRepository();
    mockGalleryRepo = MockGalleryRepository();
    fakeAnalytics = FakeAnalyticsService();
  });

  ProviderContainer createContainer() {
    return createTestContainer(overrides: [
      RepositoryProviders.studioRepository.overrideWithValue(mockStudioRepo),
      RepositoryProviders.galleryRepository.overrideWithValue(mockGalleryRepo),
      ServiceProviders.analyticsService.overrideWithValue(fakeAnalytics),
    ]);
  }

  group('StudioController (Feature-02 Phase 3B)', () {
    const tGreeting = StudioGreeting(
      message: "Let's create something amazing!",
      appName: 'Kids Artist Studio',
    );
    final tDrawings = [
      GalleryItem(
        artworkId: '1',
        title: 'Drawing 1',
        thumbnailPath: 'path1',
        updatedAt: DateTime(2026),
      ),
    ];

    test('initial state is loading and triggers load automatically', () async {
      when(() => mockStudioRepo.getGreeting()).thenAnswer((_) async => tGreeting);
      when(() => mockGalleryRepo.getRecent(limit: any(named: 'limit'))).thenAnswer((_) async => []);

      container = createContainer();

      final initialState = container.read(studioControllerProvider);
      expect(initialState.isLoading, isTrue);
      
      await container.read(studioControllerProvider.notifier).load();

      verify(() => mockStudioRepo.getGreeting()).called(1);
      verify(() => mockGalleryRepo.getRecent(limit: 5)).called(1);
    });

    test('reaches success state with greeting and recent drawings', () async {
      when(() => mockStudioRepo.getGreeting()).thenAnswer((_) async => tGreeting);
      when(() => mockGalleryRepo.getRecent(limit: 5)).thenAnswer((_) async => tDrawings);

      container = createContainer();
      await container.read(studioControllerProvider.notifier).load();

      final state = container.read(studioControllerProvider);
      expect(state.greeting, tGreeting);
      expect(state.recentDrawings, tDrawings);
      expect(state.isLoading, isFalse);
      
      expect(
        fakeAnalytics.recorded.map((e) => e.name),
        contains(StudioAnalyticsEvents.studioDashboardViewed),
      );
    });

    test('surfaces failure if studio repository fails', () async {
      when(() => mockStudioRepo.getGreeting()).thenThrow(const StorageFailure(message: 'fail'));
      when(() => mockGalleryRepo.getRecent(limit: 5)).thenAnswer((_) async => []);

      container = createContainer();
      await container.read(studioControllerProvider.notifier).load();

      final state = container.read(studioControllerProvider);
      expect(state.hasError, isTrue);
      expect(state.isLoading, isFalse);
    });

    test('tracks interaction events', () async {
      when(() => mockStudioRepo.getGreeting()).thenAnswer((_) async => tGreeting);
      when(() => mockGalleryRepo.getRecent(limit: 5)).thenAnswer((_) async => []);

      container = createContainer();
      final controller = container.read(studioControllerProvider.notifier);

      controller.trackNewDrawingTap();
      controller.trackLearnTap();
      controller.trackRecentDrawingTap('123');

      expect(fakeAnalytics.recorded.any((e) => e.name == StudioAnalyticsEvents.studioNewDrawingTap), isTrue);
      expect(fakeAnalytics.recorded.any((e) => e.name == StudioAnalyticsEvents.studioLearnTap), isTrue);
      final recentEvent = fakeAnalytics.recorded.firstWhere((e) => e.name == StudioAnalyticsEvents.studioRecentDrawingTap);
      expect(recentEvent.properties['artwork_id'], '123');
    });
  });
}
