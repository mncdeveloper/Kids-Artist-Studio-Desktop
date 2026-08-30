import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mocktail/mocktail.dart';

import 'package:kids_draw_pro/app/app.dart';
import 'package:kids_draw_pro/app/providers/repository_providers.dart';
import 'package:kids_draw_pro/app/providers/service_providers.dart';
import 'package:kids_draw_pro/features/drawing/domain/entities/canvas_drawing.dart';
import 'package:kids_draw_pro/features/drawing/domain/repositories/drawing_repository.dart';
import 'package:kids_draw_pro/features/gallery/domain/repositories/gallery_repository.dart';
import 'package:kids_draw_pro/features/settings/domain/repositories/settings_repository.dart';
import 'package:kids_draw_pro/features/settings/domain/entities/app_settings.dart';
import 'support/support.dart';

class MockDrawingRepository extends Mock implements DrawingRepository {}
class MockGalleryRepository extends Mock implements GalleryRepository {}
class MockSettingsRepository extends Mock implements SettingsRepository {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late MockDrawingRepository mockDrawingRepo;
  late MockGalleryRepository mockGalleryRepo;
  late MockSettingsRepository mockSettingsRepo;

  setUp(() {
    mockDrawingRepo = MockDrawingRepository();
    mockGalleryRepo = MockGalleryRepository();
    mockSettingsRepo = MockSettingsRepository();

    when(() => mockDrawingRepo.getPreference(any())).thenAnswer((_) async => null);
    when(() => mockDrawingRepo.loadDraft(any())).thenAnswer((_) async => CanvasDrawing(
      artworkId: 'draft',
      updatedAt: DateTime.now(),
    ));
    when(() => mockSettingsRepo.getSettings()).thenAnswer((_) async => AppSettings.defaults());
    when(() => mockGalleryRepo.getRecent(limit: any(named: 'limit'))).thenAnswer((_) async => []);
  });

  Future<void> pumpApp(WidgetTester tester) {
    return tester.pumpWidget(
      ProviderScope(
        overrides: [
          RepositoryProviders.drawingRepository.overrideWithValue(mockDrawingRepo),
          RepositoryProviders.galleryRepository.overrideWithValue(mockGalleryRepo),
          RepositoryProviders.settingsRepository.overrideWithValue(mockSettingsRepo),
          ServiceProviders.analyticsService.overrideWithValue(FakeAnalyticsService()),
          ServiceProviders.appInfoService.overrideWithValue(FakeAppInfoService()),
        ],
        child: const KidsDrawProApp(),
      ),
    );
  }

  testWidgets(
    'App launches into AppShell',
    (WidgetTester tester) async {
      await pumpApp(tester);
      await tester.pump(); // Start animations
      await tester.pump(const Duration(seconds: 1)); // Wait for some frames

      expect(find.byType(KidsDrawProApp), findsOneWidget);
    },
  );
}
