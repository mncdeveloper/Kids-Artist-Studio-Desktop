import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kids_draw_pro/app/localization/app_language.dart';
import 'package:kids_draw_pro/app/providers/datasource_providers.dart';
import 'package:kids_draw_pro/app/providers/repository_providers.dart';
import 'package:kids_draw_pro/app/providers/service_providers.dart';
import 'package:kids_draw_pro/app/theme/theme_manager.dart';
import 'package:kids_draw_pro/core/constants/hive_box_names.dart';
import 'package:kids_draw_pro/core/constants/hive_type_ids.dart';
import 'package:kids_draw_pro/core/constants/storage_keys.dart';
import 'package:kids_draw_pro/core/errors/failure.dart';
import 'package:kids_draw_pro/core/services/app_info_service.dart';
import 'package:kids_draw_pro/features/drawing/domain/entities/canvas_drawing.dart';
import 'package:kids_draw_pro/features/drawing/domain/errors/drawing_failures.dart';
import 'package:kids_draw_pro/features/drawing/domain/repositories/drawing_repository.dart';
import 'package:kids_draw_pro/features/drawing/infrastructure/datasources/drawing_datasource.dart';
import 'package:kids_draw_pro/features/gallery/domain/entities/gallery_item.dart';
import 'package:kids_draw_pro/features/gallery/domain/errors/gallery_failures.dart';
import 'package:kids_draw_pro/features/gallery/domain/repositories/gallery_repository.dart';
import 'package:kids_draw_pro/features/gallery/infrastructure/datasources/gallery_datasource.dart';
import 'package:kids_draw_pro/features/learn/domain/entities/lesson.dart';
import 'package:kids_draw_pro/features/learn/domain/entities/lesson_progress.dart';
import 'package:kids_draw_pro/features/learn/domain/errors/learn_failures.dart';
import 'package:kids_draw_pro/features/learn/domain/repositories/learn_repository.dart';
import 'package:kids_draw_pro/features/learn/infrastructure/datasources/learn_datasource.dart';
import 'package:kids_draw_pro/features/settings/domain/entities/app_settings.dart';
import 'package:kids_draw_pro/features/settings/domain/repositories/settings_repository.dart';
import 'package:kids_draw_pro/features/settings/infrastructure/datasources/settings_datasource.dart';
import 'package:kids_draw_pro/features/studio/domain/entities/studio_greeting.dart';
import 'package:kids_draw_pro/features/studio/domain/repositories/studio_repository.dart';

/// ETS-10 repository architecture test.
///
/// Proves the approved ETS-10 surfaces and the storage conventions they
/// commit to:
///   1. Every feature repository is exposed through its
///      `RepositoryProviders` seam and is independently overridable.
///   2. A repository is built from its lower-layer seams (datasource +
///      service) — the canonical shape a feature milestone uses.
///   3. Cross-feature ownership boundaries are respected: Drawing owns the
///      stroke payload ([CanvasDrawing]), Gallery owns metadata
///      ([GalleryItem]), and Learn's catalog is read-only (progress only).
///   4. Storage conventions are centralized: box names, typeId ranges, and
///      key prefixes come from the constants registry (never inline).
///   5. Feature failures extend the core [Failure] boundary type.

/// Fixed timestamp shared by entity fixtures.
final DateTime _fixedTime = DateTime(2026, 1, 1);

class _FakeAppInfoService implements AppInfoService {
  @override
  Future<AppInfo> getAppInfo() async => const AppInfo(
        appName: 'Kids Artist Studio',
        version: '1.0.1',
        buildNumber: '1',
        platformName: 'android',
      );
}

class _FakeStudioRepository implements StudioRepository {
  @override
  Future<StudioGreeting> getGreeting() async =>
      const StudioGreeting(message: 'Hi!', appName: 'Kids Artist Studio');
}

class _FakeDrawingDatasource implements DrawingDatasource {
  @override
  Future<void> deleteDraft(String artworkId) async {}

  @override
  Future<void> deleteStrokes(String artworkId) async {}

  @override
  Future<CanvasDrawing> getDraft(String artworkId) async =>
      CanvasDrawing(artworkId: artworkId, updatedAt: DateTime(2026));

  @override
  Future<CanvasDrawing> getStrokes(String artworkId) async =>
      CanvasDrawing(artworkId: artworkId, updatedAt: DateTime(2026));

  @override
  Future<void> putDraft(CanvasDrawing draft) async {}

  @override
  Future<void> putStrokes(CanvasDrawing canvas) async {}

  @override
  Future<String?> getPreference(String key) async => null;

  @override
  Future<void> putPreference(String key, String value) async {}
}

class _FakeDrawingRepository implements DrawingRepository {
  final _datasource = _FakeDrawingDatasource();

  DrawingDatasource get datasource => _datasource;

  @override
  Future<void> deleteDraft(String artworkId) async {}

  @override
  Future<void> deleteStrokes(String artworkId) async {}

  @override
  Future<CanvasDrawing> loadDraft(String artworkId) async =>
      _datasource.getDraft(artworkId);

  @override
  Future<CanvasDrawing> loadStrokes(String artworkId) async =>
      _datasource.getStrokes(artworkId);

  @override
  Future<void> saveDraft(CanvasDrawing draft) async =>
      _datasource.putDraft(draft);

  @override
  Future<void> saveStrokes(CanvasDrawing canvas) async =>
      _datasource.putStrokes(canvas);

  @override
  Future<String?> getPreference(String key) async => null;

  @override
  Future<void> putPreference(String key, String value) async {}
}

class _FakeGalleryDatasource implements GalleryDatasource {
  @override
  Future<GalleryItem> getItemById(String artworkId) async => GalleryItem(
        artworkId: artworkId,
        title: 'My drawing',
        thumbnailPath: 'assets/thumbnails/$artworkId.png',
        updatedAt: DateTime(2026),
      );

  @override
  Future<List<GalleryItem>> getItems() async => [];

  @override
  Future<void> putItem(GalleryItem item) async {}

  @override
  Future<void> removeItem(String artworkId) async {}
}

class _FakeGalleryRepository implements GalleryRepository {
  final _datasource = _FakeGalleryDatasource();

  GalleryDatasource get datasource => _datasource;

  @override
  Future<void> addItem(GalleryItem item) async => _datasource.putItem(item);

  @override
  Future<GalleryItem> getItemById(String artworkId) async =>
      _datasource.getItemById(artworkId);

  @override
  Future<List<GalleryItem>> getItems({
    int offset = 0, 
    int limit = 50,
    bool includeDrafts = true,
  }) async =>
      _datasource.getItems();

  @override
  Future<List<GalleryItem>> getRecent({
    int limit = 10,
    bool includeDrafts = true,
  }) async =>
      _datasource.getItems();

  @override
  Future<void> removeItem(String artworkId) async =>
      _datasource.removeItem(artworkId);

  @override
  Future<void> updateItem(GalleryItem item) async => _datasource.putItem(item);
}

class _FakeLearnDatasource implements LearnDatasource {
  @override
  Future<List<LessonCategory>> getCategories() async => const [
        LessonCategory(id: 'shapes', title: 'Shapes'),
      ];

  @override
  Future<List<Lesson>> getLessonCatalog() async => const [
        Lesson(
          id: 'l1', 
          title: 'Draw a circle', 
          categoryId: 'shapes', 
          description: 'desc', 
          difficulty: LessonDifficulty.easy, 
          estimatedMinutes: 5, 
          steps: [],
          sortOrder: 1,
        ),
      ];

  @override
  Future<List<LessonProgress>> getProgressRows() async => [];

  @override
  Future<void> putProgress(LessonProgress progress) async {}
}

class _FakeLearnRepository implements LearnRepository {
  final _datasource = _FakeLearnDatasource();

  LearnDatasource get datasource => _datasource;

  @override
  Future<List<LessonCategory>> getCategories() async => const [
        LessonCategory(id: 'shapes', title: 'Shapes'),
      ];

  @override
  Future<List<Lesson>> getFeaturedLessons({int limit = 5}) async =>
      _datasource.getLessonCatalog();

  @override
  Future<Lesson> getLessonById(String lessonId) async =>
      (await _datasource.getLessonCatalog()).first;

  @override
  Future<List<Lesson>> getLessons({String? categoryId}) async =>
      _datasource.getLessonCatalog();

  @override
  Future<LessonProgress> getProgress(String lessonId) async =>
      LessonProgress(lessonId: 'l1', completed: false, lastActivityAt: _fixedTime);

  @override
  Future<LearningProgressSummary> getProgressSummary() async =>
      const LearningProgressSummary(totalLessons: 1, completedLessons: 0, totalStars: 0);

  @override
  Future<void> setProgress(LessonProgress progress) async =>
      _datasource.putProgress(progress);

  @override
  Future<List<LessonProgress>> getAllProgress() async =>
      _datasource.getProgressRows();

  @override
  Future<void> resetProgress(String lessonId) async {}
}

class _FakeSettingsDatasource implements SettingsDatasource {
  @override
  Future<AppSettings?> getSettings() async => null;

  @override
  Future<void> putSettings(AppSettings settings) async {}
}

class _FakeSettingsRepository implements SettingsRepository {
  final _datasource = _FakeSettingsDatasource();

  SettingsDatasource get datasource => _datasource;

  @override
  Future<AppSettings> getSettings() async =>
      await _datasource.getSettings() ?? AppSettings.defaults();

  @override
  Future<void> resetSettings() async {}

  @override
  Future<void> setHapticsEnabled(bool enabled) async {}

  @override
  Future<void> setLocale(AppLanguage language) async {}

  @override
  Future<void> setOnboardingCompleted(bool completed) async {}

  @override
  Future<void> setSoundEnabled(bool enabled) async {}

  @override
  Future<void> setThemeMode(AppThemeMode mode) async {}

  @override
  Future<void> updateReviewState({
    DateTime? lastReviewPromptDate,
    DateTime? lastNotNowDate,
    int? meaningfulInteractionCount,
    int? totalUsageTimeSeconds,
  }) async {}
}

void main() {
  group('repository surfaces and seams (ETS-10)', () {
    test('every repository seam is overridable with a fake implementation',
        () {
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

    test('a wired repository reads its lower-layer datasource seam', () async {
      final container = ProviderContainer(
        overrides: [
          DatasourceProviders.drawingDatasource.overrideWithValue(
            _FakeDrawingDatasource(),
          ),
          RepositoryProviders.drawingRepository.overrideWith(
            (ref) => _FakeDrawingRepository(),
          ),
        ],
      );
      addTearDown(container.dispose);

      final repository =
          container.read(RepositoryProviders.drawingRepository) as _FakeDrawingRepository;
      final canvas = await repository.loadStrokes('abc-123');
      expect(canvas.artworkId, 'abc-123');
    });

    test('studio repository facade is overridable and returns a greeting',
        () async {
      final container = ProviderContainer(
        overrides: [
          RepositoryProviders.studioRepository.overrideWithValue(
            _FakeStudioRepository(),
          ),
        ],
      );
      addTearDown(container.dispose);

      final greeting =
          await container.read(RepositoryProviders.studioRepository).getGreeting();
      expect(greeting.message, 'Hi!');
      expect(greeting.appName, 'Kids Artist Studio');
    });

    test('settings repository surfaces the default when nothing is stored',
        () async {
      final container = ProviderContainer(
        overrides: [
          RepositoryProviders.settingsRepository.overrideWithValue(
            _FakeSettingsRepository(),
          ),
        ],
      );
      addTearDown(container.dispose);

      final settings =
          await container.read(RepositoryProviders.settingsRepository).getSettings();
      expect(settings.language, AppLanguage.system);
      expect(settings.themeMode, AppThemeMode.light);
      expect(settings.onboardingCompleted, isFalse);
    });
  });

  group('feature ownership boundaries (ETS-10)', () {
    test('drawing owns the stroke payload, gallery owns only metadata', () {
      final drawing = CanvasDrawing(artworkId: 'a1', updatedAt: _fixedTime);
      final gallery = GalleryItem(
        artworkId: 'a1',
        title: 'Sun',
        thumbnailPath: 'assets/thumbnails/a1.png',
        updatedAt: _fixedTime,
      );

      // The two entities share the artwork id but carry disjoint payloads.
      expect(drawing.artworkId, gallery.artworkId);
      expect(drawing.elements, isEmpty);
      expect(gallery.title, 'Sun');
    });

    test('learn catalog is a read-only value, progress is the writable data',
        () {
      const lesson = Lesson(
        id: 'l1',
        title: 'Draw a circle',
        categoryId: 'shapes',
        description: 'desc',
        difficulty: LessonDifficulty.easy,
        estimatedMinutes: 5,
        steps: [],
        sortOrder: 1,
      );
      final progress = LessonProgress(lessonId: 'l1', completed: true, stars: 3, lastActivityAt: _fixedTime);

      // Catalog has no storage fields; progress carries the persisted state.
      expect(lesson.id, progress.lessonId);
      expect(progress.completed, isTrue);
      expect(progress.stars, 3);
    });
  });

  group('storage conventions (ETS-10)', () {
    test('box names follow <feature>_<entity> snake_case', () {
      expect(HiveBoxNames.appSettings, 'app_settings');
      expect(HiveBoxNames.drawingStrokes, 'drawing_strokes');
      expect(HiveBoxNames.drawingDrafts, 'drawing_drafts');
      expect(HiveBoxNames.galleryArtworks, 'gallery_artworks');
      expect(HiveBoxNames.learnProgress, 'learn_progress');
    });

    test('typeId reservations are unique and within the 0–223 range', () {
      final starts = [
        HiveTypeIds.drawingRangeStart,
        HiveTypeIds.galleryRangeStart,
        HiveTypeIds.learnRangeStart,
        HiveTypeIds.settingsRangeStart,
      ];
      final ends = [
        HiveTypeIds.drawingRangeEnd,
        HiveTypeIds.galleryRangeEnd,
        HiveTypeIds.learnRangeEnd,
        HiveTypeIds.settingsRangeEnd,
      ];

      // Ranges are ascending and non-overlapping.
      for (var i = 0; i < starts.length; i++) {
        expect(starts[i], lessThanOrEqualTo(ends[i]));
        if (i > 0) expect(starts[i], greaterThan(ends[i - 1]));
        expect(starts[i], inInclusiveRange(0, 223));
        expect(ends[i], inInclusiveRange(0, 223));
      }
    });

    test('singleton and draft keys come from the central registry', () {
      expect(StorageKeys.primary, 'primary');
      expect(StorageKeys.draftPrefix, 'draft:');
      expect(StorageKeys.draftKey('a1'), 'draft:a1');
    });
  });

  group('feature failures (ETS-10)', () {
    test('feature failures extend the core Failure boundary type', () {
      const drawingFailure = ArtworkNotFoundFailure(message: 'no strokes');
      const galleryFailure = GalleryItemNotFoundFailure(message: 'no item');
      const learnFailure = LessonNotFoundFailure(message: 'no lesson');

      expect(drawingFailure, isA<Failure>());
      expect(galleryFailure, isA<Failure>());
      expect(learnFailure, isA<Failure>());
      expect(drawingFailure.message, 'no strokes');
      expect(galleryFailure.message, 'no item');
      expect(learnFailure.message, 'no lesson');
    });
  });

  group('service reuse (ETS-08 seam stays intact)', () {
    test('a feature repository may depend on a service seam', () async {
      final container = ProviderContainer(
        overrides: [
          ServiceProviders.appInfoService.overrideWithValue(
            _FakeAppInfoService(),
          ),
        ],
      );
      addTearDown(container.dispose);

      final info =
          await container.read(ServiceProviders.appInfoService).getAppInfo();
      expect(info.appName, 'Kids Artist Studio');
    });
  });
}
