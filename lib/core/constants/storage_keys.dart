/// Central registry of storage key conventions (ETS-10).
///
/// Every box row is keyed by the owning entity's id, which is a UUID v4
/// produced by the app layer at creation time. The reserved, non-UUID keys
/// below cover single-row and draft patterns.
abstract final class StorageKeys {
  const StorageKeys._();

  /// Key of the single settings row in `HiveBoxNames.appSettings`.
  ///
  /// The app_settings box holds exactly one `AppSettings` object under this
  /// key; the Settings datasource never stores more than one row.
  static const String primary = 'primary';

  /// Prefix of draft rows in `HiveBoxNames.drawingDrafts`.
  ///
  /// A draft is stored under `$draftPrefix<artworkId>` (e.g.
  /// `draft:7f9c…`); its final save lives in `drawing_strokes` under the
  /// bare `artworkId`, so drafts and saves never collide.
  static const String draftPrefix = 'draft:';

  /// Returns the draft box key for [artworkId].
  static String draftKey(String artworkId) => '$draftPrefix$artworkId';
}
