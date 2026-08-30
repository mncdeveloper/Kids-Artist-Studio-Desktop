import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:kids_draw_pro/app/providers/repository_providers.dart';
import 'package:kids_draw_pro/features/drawing/application/state/drawing_state.dart';
import 'package:kids_draw_pro/features/drawing/domain/repositories/drawing_repository.dart';
import 'package:kids_draw_pro/features/drawing/presentation/widgets/drawing_toolbar.dart';
import 'package:kids_draw_pro/features/drawing/presentation/controllers/drawing_controller.dart';
import '../../../../support/support.dart';

class MockDrawingRepository extends Mock implements DrawingRepository {}

void main() {
  late MockDrawingRepository mockRepository;

  setUp(() {
    mockRepository = MockDrawingRepository();
    when(() => mockRepository.getPreference(any())).thenAnswer((_) async => null);
    when(() => mockRepository.putPreference(any(), any())).thenAnswer((_) async {});
  });

  Widget createTestWidget() {
    return ProviderScope(
      overrides: [
        RepositoryProviders.drawingRepository.overrideWithValue(mockRepository),
      ],
      child: const MaterialApp(
        home: Scaffold(
          body: DrawingToolbar(),
        ),
      ),
    );
  }

  group('Sticker Picker Sync (Feature-06D Fix)', () {
    testWidgets('switching packs updates state and maintains sync', (tester) async {
      await tester.pumpWidget(createTestWidget());
      
      final container = ProviderScope.containerOf(tester.element(find.byType(DrawingToolbar)));
      final controller = container.read(drawingControllerProvider.notifier);

      // 1. Open Stickers
      controller.setTool(DrawingTool.stickers);
      await tester.pumpAndSettle();

      // Verify Favorites Pack is initial (it's first in _allTabs)
      expect(find.text('Favorites'), findsOneWidget);
      expect(find.text('No favorites yet'), findsOneWidget);

      // 2. Tap Starter Pack tab
      await tester.tap(find.text('Starter Pack'));
      await tester.pumpAndSettle();

      // Verify state updated
      expect(container.read(drawingControllerProvider).selectedStickerPackId, 'starter');
      // Verify content updated
      expect(find.text('Puppy'), findsOneWidget); 

      // 3. Tap Space Pack tab
      await tester.tap(find.text('Space Pack'));
      await tester.pumpAndSettle();
      expect(find.text('Alien'), findsOneWidget);

      // 4. Collapse and Reopen
      controller.collapseToolPanel();
      await tester.pumpAndSettle();
      expect(find.text('Alien'), findsNothing);

      controller.toggleToolPanel();
      await tester.pumpAndSettle();

      // Verify Space Pack is STILL selected (restored from state)
      expect(find.text('Alien'), findsOneWidget);
      expect(container.read(drawingControllerProvider).selectedStickerPackId, 'space');
    });

    testWidgets('favoriting a sticker updates Favorites tab', (tester) async {
      await tester.pumpWidget(createTestWidget());
      final container = ProviderScope.containerOf(tester.element(find.byType(DrawingToolbar)));
      final controller = container.read(drawingControllerProvider.notifier);

      controller.setTool(DrawingTool.stickers);
      await tester.pumpAndSettle();

      // Switch to Starter
      await tester.tap(find.text('Starter Pack'));
      await tester.pumpAndSettle();

      // Favorite Puppy
      await tester.tap(find.byIcon(Icons.favorite_border_rounded).first);
      await tester.pump();

      // Switch to Favorites
      await tester.tap(find.text('Favorites'));
      await tester.pumpAndSettle();

      // Verify Puppy is there
      expect(find.text('Puppy'), findsOneWidget);
      expect(find.byIcon(Icons.favorite_rounded), findsOneWidget);
    });

    testWidgets('closing and reopening picker restores correct selected pack', (tester) async {
      await tester.pumpWidget(createTestWidget());
      final container = ProviderScope.containerOf(tester.element(find.byType(DrawingToolbar)));
      final controller = container.read(drawingControllerProvider.notifier);

      controller.setTool(DrawingTool.stickers);
      await tester.pumpAndSettle();

      // Switch to Space
      await tester.tap(find.text('Space Pack'));
      await tester.pumpAndSettle();
      expect(container.read(drawingControllerProvider).selectedStickerPackId, 'space');

      // Collapse
      controller.collapseToolPanel();
      await tester.pumpAndSettle();

      // Switch to Brush then back to Stickers
      controller.setTool(DrawingTool.brush);
      await tester.pumpAndSettle();
      controller.setTool(DrawingTool.stickers);
      await tester.pumpAndSettle();

      // Verify sync is maintained after remount
      expect(container.read(drawingControllerProvider).selectedStickerPackId, 'space');
      expect(find.text('Alien'), findsOneWidget);
    });

    testWidgets('sticker grid does not change pack when scrolled', (tester) async {
      await tester.pumpWidget(createTestWidget());
      final container = ProviderScope.containerOf(tester.element(find.byType(DrawingToolbar)));
      
      container.read(drawingControllerProvider.notifier).setTool(DrawingTool.stickers);
      await tester.pumpAndSettle();

      // Switch to Starter Pack first to ensure we have a ListView to scroll
      await tester.tap(find.text('Starter Pack'));
      await tester.pumpAndSettle();

      // Scroll the sticker list horizontally
      await tester.drag(find.byType(ListView).last, const Offset(-300, 0));
      await tester.pumpAndSettle();

      // Pack should still be Starter
      expect(container.read(drawingControllerProvider).selectedStickerPackId, 'starter');
    });
  });
}
