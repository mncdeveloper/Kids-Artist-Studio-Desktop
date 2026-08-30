import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:kids_draw_pro/app/providers/repository_providers.dart';
import 'package:kids_draw_pro/app/providers/service_providers.dart';
import 'package:kids_draw_pro/core/errors/failure.dart';
import 'package:kids_draw_pro/features/drawing/domain/repositories/drawing_repository.dart';
import 'package:kids_draw_pro/features/gallery/domain/entities/gallery_item.dart';
import 'package:kids_draw_pro/features/gallery/domain/repositories/gallery_repository.dart';
import 'package:kids_draw_pro/features/gallery/presentation/pages/gallery_page.dart';
import 'package:kids_draw_pro/features/gallery/presentation/widgets/gallery_card.dart';
import 'package:kids_draw_pro/features/gallery/presentation/widgets/gallery_grid.dart';
import 'package:kids_draw_pro/kds/kds.dart';
import '../../../../support/support.dart';

class MockGalleryRepository extends Mock implements GalleryRepository {}
class MockDrawingRepository extends Mock implements DrawingRepository {}

void main() {
  late MockGalleryRepository mockRepository;
  late MockDrawingRepository mockDrawingRepository;
  late FakeAnalyticsService fakeAnalytics;

  setUp(() {
    mockRepository = MockGalleryRepository();
    mockDrawingRepository = MockDrawingRepository();
    fakeAnalytics = FakeAnalyticsService();

    when(() => mockDrawingRepository.getPreference(any())).thenAnswer((_) async => null);
    when(() => mockDrawingRepository.putPreference(any(), any())).thenAnswer((_) async {});
  });

  Widget createTestWidget() {
    return ProviderScope(
      overrides: [
        RepositoryProviders.galleryRepository.overrideWithValue(mockRepository),
        RepositoryProviders.drawingRepository.overrideWithValue(mockDrawingRepository),
        ServiceProviders.analyticsService.overrideWithValue(fakeAnalytics),
      ],
      child: const LocalizationTestWrapper(
        child: GalleryPage(),
      ),
    );
  }

  group('GalleryPage Widget Tests', () {
    final tItem = GalleryItem(
      artworkId: 'art-1',
      title: 'My Masterpiece',
      thumbnailPath: 'path',
      updatedAt: DateTime.now(),
    );

    testWidgets('renders empty state when no drawings exist', (tester) async {
      when(() => mockRepository.getItems()).thenAnswer((_) async => []);

      await tester.pumpWidget(createTestWidget());
      await tester.pump(); // Start load
      await tester.pump(); // Finish load

      expect(find.text('No artwork yet'), findsOneWidget);
    });

    testWidgets('renders grid when drawings exist', (tester) async {
      when(() => mockRepository.getItems()).thenAnswer((_) async => [tItem]);

      await tester.pumpWidget(createTestWidget());
      await tester.pump();
      await tester.pump();

      expect(find.byType(GalleryGrid), findsOneWidget);
      expect(find.text('My Masterpiece'), findsOneWidget);
    });

    testWidgets('shows delete confirmation dialog and triggers delete', (tester) async {
      // Set larger screen size
      tester.view.physicalSize = const Size(2000, 1000);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      when(() => mockRepository.getItems()).thenAnswer((_) async => [tItem]);
      when(() => mockRepository.removeItem(any())).thenAnswer((_) async {});

      await tester.pumpWidget(createTestWidget());
      await tester.pump();
      await tester.pump();

      // Tap menu icon in GalleryCard
      await tester.tap(find.byIcon(Icons.more_vert_rounded));
      await tester.pumpAndSettle();

      // Tap Delete option
      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();

      // Dialog should appear
      expect(find.byType(AuroraDialog), findsOneWidget);

      // Confirm delete
      final confirmBtn = find.descendant(
        of: find.byType(AuroraDialog), 
        matching: find.byType(AuroraButton),
      ).first;
      
      await tester.tap(confirmBtn, warnIfMissed: false);
      await tester.pump(); // Close dialog
      await tester.pump(const Duration(milliseconds: 500)); // Finish animations

      verify(() => mockRepository.removeItem('art-1')).called(1);
      expect(fakeAnalytics.recorded.any((e) => e.name == 'artwork_deleted'), isTrue);
    });

    testWidgets('tracks analytics on artwork tap', (tester) async {
      when(() => mockRepository.getItems()).thenAnswer((_) async => [tItem]);
      when(() => mockDrawingRepository.loadDraft(any())).thenAnswer((_) async => throw const NotFoundFailure(message: ''));
      when(() => mockDrawingRepository.loadStrokes(any())).thenAnswer((_) async => throw const NotFoundFailure(message: ''));

      await tester.pumpWidget(createTestWidget());
      await tester.pump();
      await tester.pump();

      await tester.tap(find.byType(GalleryCard));
      await tester.pump();

      expect(fakeAnalytics.recorded.any((e) => e.name == 'artwork_opened'), isTrue);
    });
  });
}

