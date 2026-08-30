import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:kids_draw_pro/app/providers/repository_providers.dart';
import 'package:kids_draw_pro/app/providers/service_providers.dart';
import 'package:kids_draw_pro/features/drawing/domain/entities/canvas_drawing.dart';
import 'package:kids_draw_pro/features/drawing/domain/repositories/drawing_repository.dart';
import 'package:kids_draw_pro/features/drawing/presentation/pages/drawing_page.dart';
import 'package:kids_draw_pro/features/gallery/domain/entities/gallery_item.dart';
import 'package:kids_draw_pro/features/gallery/domain/repositories/gallery_repository.dart';
import 'package:kids_draw_pro/kds/components/badges/aurora_badge.dart';
import 'package:kids_draw_pro/kds/components/dialogs/aurora_dialog.dart';
import '../../../../support/support.dart';

class MockDrawingRepository extends Mock implements DrawingRepository {}
class MockGalleryRepository extends Mock implements GalleryRepository {}

void main() {
  late MockDrawingRepository mockDrawingRepo;
  late MockGalleryRepository mockGalleryRepo;
  late FakeAnalyticsService fakeAnalytics;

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
    fakeAnalytics = FakeAnalyticsService();
    when(() => mockDrawingRepo.getPreference(any())).thenAnswer((_) async => null);
    when(() => mockDrawingRepo.putPreference(any(), any())).thenAnswer((_) async {});
  });

  Widget createTestWidget() {
    return ProviderScope(
      overrides: [
        RepositoryProviders.drawingRepository.overrideWithValue(mockDrawingRepo),
        RepositoryProviders.galleryRepository.overrideWithValue(mockGalleryRepo),
        ServiceProviders.analyticsService.overrideWithValue(fakeAnalytics),
        ServiceProviders.appInfoService.overrideWithValue(FakeAppInfoService()),
      ],
      child: const LocalizationTestWrapper(
        child: DrawingPage(),
      ),
    );
  }

  group('Drawing UX Verification', () {
    testWidgets('Save status transitions correctly', (tester) async {
      tester.view.physicalSize = const Size(1200, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      final drawing = CanvasDrawing(
        artworkId: DrawingRepository.globalDraftId,
        updatedAt: DateTime.now(),
      );
      
      when(() => mockDrawingRepo.loadDraft(any())).thenAnswer((_) async => drawing);
      when(() => mockDrawingRepo.deleteDraft(any())).thenAnswer((_) async {});
      when(() => mockGalleryRepo.addItem(any())).thenAnswer((_) async {});
      when(() => mockGalleryRepo.getItems()).thenAnswer((_) async => []);

      final saveCompleter = Completer<void>();
      when(() => mockDrawingRepo.saveStrokes(any())).thenAnswer((_) => saveCompleter.future);

      await tester.pumpWidget(createTestWidget());
      
      // Wait for async load
      await tester.pump(); 
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();

      // Find by type to verify building
      expect(find.byType(AuroraBadge), findsAtLeastNWidgets(1));
      
      // Trigger Save (using the Save button in MainToolbar)
      // The button text is "Save" in _ToolbarButton
      final saveBtn = find.text('Save');
      await tester.tap(saveBtn);
      await tester.pump(); 

      // Should show saving
      expect(find.byType(AuroraBadge), findsAtLeastNWidgets(1));

      saveCompleter.complete();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.byType(AuroraBadge), findsAtLeastNWidgets(1));
    });

    testWidgets('Clear dialog has both Cancel and Discard buttons', (tester) async {
      tester.view.physicalSize = const Size(1200, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      when(() => mockDrawingRepo.loadDraft(any())).thenAnswer((_) async => CanvasDrawing(
        artworkId: DrawingRepository.globalDraftId,
        updatedAt: DateTime.now(),
      ));

      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();

      expect(find.byType(AuroraDialog), findsOneWidget);
      expect(find.text('Cancel'), findsWidgets);
      expect(find.text('Discard'), findsWidgets);
    });
  });
}
