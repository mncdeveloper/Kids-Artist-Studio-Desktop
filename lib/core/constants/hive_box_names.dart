/// Central registry of Hive box names — the storage schema (ETS-06).
///
/// Naming contract:
///   - lowercase `snake_case`
///   - app-level boxes are unprefixed (e.g. `app_settings`)
///   - feature boxes are prefixed `<feature>_<entity>` (e.g.
///     `gallery_artworks`) and are added by the owning feature milestone
///
/// Every app-level name here is opened at startup by
/// `core/services/hive_initializer.dart`. Feature boxes are opened by their
/// owning feature's datasource (or registered in `HiveInitializer.openBoxes`
/// if the feature wants them opened eagerly at boot).
abstract final class HiveBoxNames {
  const HiveBoxNames._();

  /// App-level persisted preferences (theme mode, locale, …). Opened at
  /// startup as foundation; read/written by the Settings feature milestone.
  static const String appSettings = 'app_settings';

  /// Drawing feature — saved canvas stroke payloads, keyed by `artworkId`.
  /// Opened by the Drawing feature's datasource.
  static const String drawingStrokes = 'drawing_strokes';

  /// Drawing feature — in-progress canvas drafts, keyed by `artworkId`
  /// with a draft key prefix (`StorageKeys.draftPrefix`). Opened by the
  /// Drawing feature's datasource.
  static const String drawingDrafts = 'drawing_drafts';

  /// Drawing feature — UI preferences (last color, size, brush type, …).
  static const String drawingPreferences = 'drawing_preferences';

  /// Gallery feature — artwork metadata rows, keyed by `artworkId`
  /// (single `GalleryItem` per row, thumbnail ref + title + updatedAt).
  /// Opened by the Gallery feature's datasource.
  static const String galleryArtworks = 'gallery_artworks';

  /// Learn feature — one `LessonProgress` row per lesson, keyed by
  /// `lessonId`. The lesson *catalog* itself is bundled assets (ETS-10),
  /// never persisted. Opened by the Learn feature's datasource.
  static const String learnProgress = 'learn_progress';
}
