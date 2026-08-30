import 'dart:async';
import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:kids_draw_pro/app/providers/repository_providers.dart';
import 'package:kids_draw_pro/app/providers/service_providers.dart';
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
      ServiceProviders.analyticsService.overrideWithValue(FakeAnalyticsService()),
    ]);
  });

  group('Sticker Discovery (Feature-06E)', () {
    test('toggleFavorite updates set and calls repository', () async {
      final controller = container.read(drawingControllerProvider.notifier);
      
      controller.toggleFavorite('stk_star');
      expect(container.read(drawingControllerProvider).favoriteStickerIds.contains('stk_star'), isTrue);
      verify(() => mockRepository.putPreference('favorite_sticker_ids', any())).called(1);

      controller.toggleFavorite('stk_star');
      expect(container.read(drawingControllerProvider).favoriteStickerIds.contains('stk_star'), isFalse);
      verify(() => mockRepository.putPreference('favorite_sticker_ids', any())).called(1);
    });

    test('recent list limits to 12 and moves existing to front', () {
      final controller = container.read(drawingControllerProvider.notifier);
      
      for (int i = 0; i < 15; i++) {
        controller.setSticker('stk_$i');
      }
      
      final state = container.read(drawingControllerProvider);
      expect(state.recentStickerIds.length, 12);
      expect(state.recentStickerIds.first, 'stk_14');

      // Reuse stk_5
      controller.setSticker('stk_5');
      expect(container.read(drawingControllerProvider).recentStickerIds.first, 'stk_5');
      expect(container.read(drawingControllerProvider).recentStickerIds.length, 12);
    });

    test('recent/favorite states are independent', () {
      final controller = container.read(drawingControllerProvider.notifier);
      
      controller.toggleFavorite('stk_kitten');
      expect(container.read(drawingControllerProvider).favoriteStickerIds.contains('stk_kitten'), isTrue);
      expect(container.read(drawingControllerProvider).recentStickerIds.contains('stk_kitten'), isFalse);

      controller.setSticker('stk_puppy');
      expect(container.read(drawingControllerProvider).recentStickerIds.contains('stk_puppy'), isTrue);
      expect(container.read(drawingControllerProvider).favoriteStickerIds.contains('stk_puppy'), isFalse);
    });

    test('favorites and recents persist across restart', () async {
      final mockRepo2 = MockDrawingRepository();
      final favs = ['stk_star'];
      final recs = ['stk_moon'];
      
      when(() => mockRepo2.getPreference(any())).thenAnswer((_) async => null);
      when(() => mockRepo2.getPreference('favorite_sticker_ids')).thenAnswer((_) async => jsonEncode(favs));
      when(() => mockRepo2.getPreference('recent_sticker_ids')).thenAnswer((_) async => jsonEncode(recs));

      final container2 = ProviderContainer(overrides: [
        RepositoryProviders.drawingRepository.overrideWithValue(mockRepo2),
        ServiceProviders.analyticsService.overrideWithValue(FakeAnalyticsService()),
      ]);
      addTearDown(container2.dispose);

      // Trigger initialization and wait for lazy load
      final completer = Completer<DrawingState>();
      container2.listen<DrawingState>(
        drawingControllerProvider,
        (prev, next) {
          if (!next.isLoading) {
            if (!completer.isCompleted) completer.complete(next);
          }
        },
        fireImmediately: true,
      );

      final state = await completer.future.timeout(const Duration(seconds: 5));
      expect(state.favoriteStickerIds, contains('stk_star'));
      expect(state.recentStickerIds, contains('stk_moon'));
    });
  });
}
