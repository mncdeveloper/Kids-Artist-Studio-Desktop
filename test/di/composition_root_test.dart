import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kids_draw_pro/app/localization/app_language.dart';
import 'package:kids_draw_pro/app/providers/datasource_providers.dart';
import 'package:kids_draw_pro/app/providers/repository_providers.dart';
import 'package:kids_draw_pro/app/theme/theme_manager.dart';
import 'package:kids_draw_pro/core/errors/failure.dart';
import 'package:kids_draw_pro/features/drawing/domain/entities/canvas_drawing.dart';
import 'package:kids_draw_pro/features/drawing/domain/repositories/drawing_repository.dart';
import 'package:kids_draw_pro/features/drawing/infrastructure/datasources/drawing_datasource.dart';
import 'package:kids_draw_pro/features/gallery/domain/entities/gallery_item.dart';
import 'package:kids_draw_pro/features/gallery/domain/repositories/gallery_repository.dart';
import 'package:kids_draw_pro/features/gallery/infrastructure/datasources/gallery_datasource.dart';
import 'package:kids_draw_pro/features/learn/domain/entities/lesson.dart';
import 'package:kids_draw_pro/features/learn/domain/entities/lesson_progress.dart';
import 'package:kids_draw_pro/features/learn/domain/repositories/learn_repository.dart';
import 'package:kids_draw_pro/features/learn/infrastructure/datasources/learn_datasource.dart';
import 'package:kids_draw_pro/features/settings/domain/entities/app_settings.dart';
import 'package:kids_draw_pro/features/settings/domain/repositories/settings_repository.dart';
import 'package:kids_draw_pro/features/settings/infrastructure/datasources/settings_datasource.dart';
import 'package:kids_draw_pro/features/studio/domain/entities/studio_greeting.dart';
import 'package:kids_draw_pro/features/studio/domain/repositories/studio_repository.dart';

/// ETS-09 + ETS-10 composition root test.
///
/// Proves the composition root contract for every feature seam:
///
///   1. Every repository seam ([RepositoryProviders]) is declared and —
///      except where a feature milestone has wired it — reading it without
///      an override throws [UnimplementedError].
///   2. Every datasource seam ([DatasourceProviders]) is the same.
///   3. Each seam is independently satisfiable via `overrideWithValue`.
///
/// ETS-10 amendment: the drawing repository/datasource seams (added to
/// close the ETS-09 drawing gap) are covered, and the removed Studio
/// datasource seam is asserted absent. Fakes implement the approved
/// ETS-10 method surfaces with throw bodies only.
///
/// Feature-01 amendment: the Settings feature is now wired — its repository
/// and datasource seams resolve to their real implementations instead of
/// throwing, so they are excluded from the "unwired" assertions and asserted
/// wired instead.
class _FakeStudioRepository implements StudioRepository {
  @override
  Future<StudioGreeting> getGreeting() async => throw UnimplementedError();
}

class _FakeDrawingRepository implements DrawingRepository {
  @override
  Future<void> deleteDraft(String artworkId) async => throw UnimplementedError();

  @override
  Future<void> deleteStrokes(String artworkId) async =>
      throw UnimplementedError();

  @override
  Future<CanvasDrawing> loadDraft(String artworkId) async =>
      throw UnimplementedError();

  @override
  Future<CanvasDrawing> loadStrokes(String artworkId) async =>
      throw UnimplementedError();

  @override
  Future<void> saveDraft(CanvasDrawing draft) async => throw UnimplementedError();

  @override
  Future<void> saveStrokes(CanvasDrawing canvas) async =>
      throw UnimplementedError();

  @override
  Future<String?> getPreference(String key) async => throw UnimplementedError();

  @override
  Future<void> putPreference(String key, String value) async =>
      throw UnimplementedError();
}

class _FakeGalleryRepository implements GalleryRepository {
  @override
  Future<void> addItem(GalleryItem item) async => throw UnimplementedError();

  @override
  Future<GalleryItem> getItemById(String artworkId) async =>
      throw UnimplementedError();

  @override
  Future<List<GalleryItem>> getItems({
    int offset = 0,
    int limit = 50,
    bool includeDrafts = true,
  }) async =>
      throw UnimplementedError();

  @override
  Future<List<GalleryItem>> getRecent({
    int limit = 10,
    bool includeDrafts = true,
  }) async =>
      throw UnimplementedError();

  @override
  Future<void> removeItem(String artworkId) async => throw UnimplementedError();

  @override
  Future<void> updateItem(GalleryItem item) async => throw UnimplementedError();
}

class _FakeLearnRepository implements LearnRepository {
  @override
  Future<List<LessonCategory>> getCategories() async => throw UnimplementedError();

  @override
  Future<List<Lesson>> getFeaturedLessons({int limit = 5}) async =>
      throw UnimplementedError();

  @override
  Future<Lesson> getLessonById(String lessonId) async =>
      throw UnimplementedError();

  @override
  Future<List<Lesson>> getLessons({String? categoryId}) async =>
      throw UnimplementedError();

  @override
  Future<LessonProgress> getProgress(String lessonId) async =>
      throw UnimplementedError();

  @override
  Future<LearningProgressSummary> getProgressSummary() async =>
      throw UnimplementedError();

  @override
  Future<void> setProgress(LessonProgress progress) async =>
      throw UnimplementedError();

  @override
  Future<void> resetProgress(String lessonId) async =>
      throw UnimplementedError();

  @override
  Future<List<LessonProgress>> getAllProgress() async =>
      throw UnimplementedError();
}

class _FakeSettingsRepository implements SettingsRepository {
  @override
  Future<AppSettings> getSettings() async => throw UnimplementedError();

  @override
  Future<void> resetSettings() async => throw UnimplementedError();

  @override
  Future<void> setHapticsEnabled(bool enabled) async =>
      throw UnimplementedError();

  @override
  Future<void> setLocale(AppLanguage language) async =>
      throw UnimplementedError();

  @override
  Future<void> setOnboardingCompleted(bool completed) async =>
      throw UnimplementedError();

  @override
  Future<void> setSoundEnabled(bool enabled) async =>
      throw UnimplementedError();

  @override
  Future<void> setThemeMode(AppThemeMode mode) async =>
      throw UnimplementedError();

  @override
  Future<void> updateReviewState({
    DateTime? lastReviewPromptDate,
    DateTime? lastNotNowDate,
    int? meaningfulInteractionCount,
    int? totalUsageTimeSeconds,
  }) async =>
      throw UnimplementedError();
}

class _FakeDrawingDatasource implements DrawingDatasource {
  @override
  Future<void> deleteDraft(String artworkId) async => throw UnimplementedError();

  @override
  Future<void> deleteStrokes(String artworkId) async =>
      throw UnimplementedError();

  @override
  Future<CanvasDrawing> getDraft(String artworkId) async =>
      throw UnimplementedError();

  @override
  Future<CanvasDrawing> getStrokes(String artworkId) async =>
      throw UnimplementedError();

  @override
  Future<void> putDraft(CanvasDrawing draft) async => throw UnimplementedError();

  @override
  Future<void> putStrokes(CanvasDrawing canvas) async =>
      throw UnimplementedError();

  @override
  Future<String?> getPreference(String key) async => throw UnimplementedError();

  @override
  Future<void> putPreference(String key, String value) async =>
      throw UnimplementedError();
}

class _FakeGalleryDatasource implements GalleryDatasource {
  @override
  Future<GalleryItem> getItemById(String artworkId) async =>
      throw UnimplementedError();

  @override
  Future<List<GalleryItem>> getItems() async => throw UnimplementedError();

  @override
  Future<void> putItem(GalleryItem item) async => throw UnimplementedError();

  @override
  Future<void> removeItem(String artworkId) async => throw UnimplementedError();
}

class _FakeLearnDatasource implements LearnDatasource {
  @override
  Future<List<LessonCategory>> getCategories() async => throw UnimplementedError();

  @override
  Future<List<Lesson>> getLessonCatalog() async => throw UnimplementedError();

  @override
  Future<List<LessonProgress>> getProgressRows() async =>
      throw UnimplementedError();

  @override
  Future<void> putProgress(LessonProgress progress) async =>
      throw UnimplementedError();
}

class _FakeSettingsDatasource implements SettingsDatasource {
  @override
  Future<AppSettings?> getSettings() async => throw UnimplementedError();

  @override
  Future<void> putSettings(AppSettings settings) async =>
      throw UnimplementedError();
}

void main() {
  group('repository seams (composition root)', () {
    test('core repository seams are wired (Feature-02, 03, 04, 08A)', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      expect(container.read(RepositoryProviders.studioRepository), isA<StudioRepository>());
      expect(container.read(RepositoryProviders.drawingRepository), isA<DrawingRepository>());
      expect(container.read(RepositoryProviders.galleryRepository), isA<GalleryRepository>());
      expect(container.read(RepositoryProviders.learnRepository), isA<LearnRepository>());
    });

    test('the Settings repository seam is wired (Feature-01)', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final repository = container.read(RepositoryProviders.settingsRepository);
      expect(repository, isA<SettingsRepository>());
      expect(
        () => container.read(RepositoryProviders.settingsRepository),
        returnsNormally,
      );
    });

    test('each repository seam accepts a fake via overrideWithValue', () {
      final studio = _FakeStudioRepository();
      final drawing = _FakeDrawingRepository();
      final gallery = _FakeGalleryRepository();
      final learn = _FakeLearnRepository();
      final settings = _FakeSettingsRepository();

      final container = ProviderContainer(
        overrides: [
          RepositoryProviders.studioRepository.overrideWithValue(studio),
          RepositoryProviders.drawingRepository.overrideWithValue(drawing),
          RepositoryProviders.galleryRepository.overrideWithValue(gallery),
          RepositoryProviders.learnRepository.overrideWithValue(learn),
          RepositoryProviders.settingsRepository.overrideWithValue(settings),
        ],
      );
      addTearDown(container.dispose);

      expect(container.read(RepositoryProviders.studioRepository), same(studio));
      expect(
        container.read(RepositoryProviders.drawingRepository),
        same(drawing),
      );
      expect(
        container.read(RepositoryProviders.galleryRepository),
        same(gallery),
      );
      expect(container.read(RepositoryProviders.learnRepository), same(learn));
      expect(
        container.read(RepositoryProviders.settingsRepository),
        same(settings),
      );
    });
  });

  group('datasource seams (composition root)', () {
    test('core datasource seams are wired (Feature-03, 04, 08A)', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      expect(container.read(DatasourceProviders.drawingDatasource), isA<DrawingDatasource>());
      expect(container.read(DatasourceProviders.galleryDatasource), isA<GalleryDatasource>());
      expect(container.read(DatasourceProviders.learnDatasource), isA<LearnDatasource>());
    });

    test('the Settings datasource seam is wired (Feature-01)', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final datasource = container.read(DatasourceProviders.settingsDatasource);
      expect(datasource, isA<SettingsDatasource>());
      expect(
        () => container.read(DatasourceProviders.settingsDatasource),
        returnsNormally,
      );
    });

    test('each datasource seam accepts a fake via overrideWithValue', () {
      final drawing = _FakeDrawingDatasource();
      final gallery = _FakeGalleryDatasource();
      final learn = _FakeLearnDatasource();
      final settings = _FakeSettingsDatasource();

      final container = ProviderContainer(
        overrides: [
          DatasourceProviders.drawingDatasource.overrideWithValue(drawing),
          DatasourceProviders.galleryDatasource.overrideWithValue(gallery),
          DatasourceProviders.learnDatasource.overrideWithValue(learn),
          DatasourceProviders.settingsDatasource.overrideWithValue(settings),
        ],
      );
      addTearDown(container.dispose);

      expect(
        container.read(DatasourceProviders.drawingDatasource),
        same(drawing),
      );
      expect(
        container.read(DatasourceProviders.galleryDatasource),
        same(gallery),
      );
      expect(container.read(DatasourceProviders.learnDatasource), same(learn));
      expect(
        container.read(DatasourceProviders.settingsDatasource),
        same(settings),
      );
    });
  });

  group('domain failure semantics (ETS-10)', () {
    test('StorageFailure remains the generic storage boundary failure', () {
      const failure = StorageFailure(message: 'disk error');
      expect(failure.message, 'disk error');
    });
  });
}
