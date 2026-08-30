import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:kids_draw_pro/app/providers/repository_providers.dart';
import 'package:kids_draw_pro/app/providers/service_providers.dart';
import 'package:kids_draw_pro/features/drawing/domain/repositories/drawing_repository.dart';
import 'package:kids_draw_pro/features/gallery/domain/entities/gallery_item.dart';
import 'package:kids_draw_pro/features/gallery/domain/repositories/gallery_repository.dart';
import 'package:kids_draw_pro/features/studio/domain/entities/studio_greeting.dart';
import 'package:kids_draw_pro/features/studio/domain/repositories/studio_repository.dart';
import 'package:kids_draw_pro/features/studio/presentation/pages/studio_page.dart';
import '../../../../support/support.dart';

class MockStudioRepository extends Mock implements StudioRepository {}
class MockGalleryRepository extends Mock implements GalleryRepository {}

void main() {
  late MockStudioRepository mockStudioRepo;
  late MockGalleryRepository mockGalleryRepo;
  late FakeAnalyticsService fakeAnalytics;

  setUp(() {
    mockStudioRepo = MockStudioRepository();
    mockGalleryRepo = MockGalleryRepository();
    fakeAnalytics = FakeAnalyticsService();
    
    // Add missing mocks for DrawingController initialization
    final mockDrawingRepo = MockDrawingRepository();
    when(() => mockDrawingRepo.getPreference(any())).thenAnswer((_) async => null);
    when(() => mockDrawingRepo.putPreference(any(), any())).thenAnswer((_) async {});
  });

  Widget createTestWidget() {
    return ProviderScope(
      overrides: [
        RepositoryProviders.studioRepository.overrideWithValue(mockStudioRepo),
        RepositoryProviders.galleryRepository.overrideWithValue(mockGalleryRepo),
        RepositoryProviders.drawingRepository.overrideWithValue(MockDrawingRepository()),
        ServiceProviders.analyticsService.overrideWithValue(fakeAnalytics),
        ServiceProviders.appInfoService.overrideWithValue(FakeAppInfoService()),
      ],
      child: const LocalizationTestWrapper(
        child: StudioPage(),
      ),
    );
  }

  Future<void> pumpStudioPage(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1200, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(createTestWidget());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(milliseconds: 100));
  }

  group('StudioPage Widget Tests', () {
    const tGreeting = StudioGreeting(
      message: "Welcome",
      appName: 'Test App',
    );

    testWidgets('renders greeting and empty state when no drawings', (tester) async {
      when(() => mockStudioRepo.getGreeting()).thenAnswer((_) async => tGreeting);
      when(() => mockGalleryRepo.getRecent(limit: 5)).thenAnswer((_) async => []);

      await pumpStudioPage(tester);

      expect(find.text("Welcome"), findsWidgets);
      expect(find.text('No masterpieces yet'), findsWidgets);
    });

    testWidgets('renders horizontal list when drawings exist', (tester) async {
      final tDrawings = [
        GalleryItem(
          artworkId: '1',
          title: 'My Masterpiece',
          thumbnailPath: 'path',
          updatedAt: DateTime.now(),
        ),
      ];
      when(() => mockStudioRepo.getGreeting()).thenAnswer((_) async => tGreeting);
      when(() => mockGalleryRepo.getRecent(limit: 5)).thenAnswer((_) async => tDrawings);

      await pumpStudioPage(tester);

      expect(find.text('My Masterpiece'), findsWidgets);
    });

    testWidgets('tracks analytics on button taps', (tester) async {
      when(() => mockStudioRepo.getGreeting()).thenAnswer((_) async => tGreeting);
      when(() => mockGalleryRepo.getRecent(limit: 5)).thenAnswer((_) async => []);

      await pumpStudioPage(tester);

      await tester.tap(find.text('Draw').first);
      await tester.pump();

      expect(fakeAnalytics.recorded.any((e) => e.name == 'studio_new_drawing_tap'), isTrue);
    });
  });
}

class MockDrawingRepository extends Mock implements DrawingRepository {}
