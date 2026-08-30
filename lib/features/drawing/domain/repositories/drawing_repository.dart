import '../../../../core/errors/failure.dart';
import '../entities/canvas_drawing.dart';
import '../errors/drawing_failures.dart';

/// Contract for the Drawing feature's data access (ETS-10).
///
///   UI → DrawingController → DrawingRepository → DrawingDatasource → storage
///
/// Refined for Draft vs Gallery Workflow:
/// - There is exactly ONE auto-saved draft, identified by [globalDraftId].
/// - Gallery artworks are stored as final strokes and never auto-saved.
abstract interface class DrawingRepository {
  /// Reserved ID for the single global auto-save draft.
  static const String globalDraftId = 'global_draft';

  /// Persists [canvas] as the artwork's strokes (replace-by-id).
  ///
  /// Upserts by [CanvasDrawing.artworkId]. Throws [StorageFailure] on
  /// unexpected infrastructure errors.
  Future<void> saveStrokes(CanvasDrawing canvas);

  /// Returns the saved strokes for [artworkId], or throws
  /// [ArtworkNotFoundFailure] when the artwork has no saved strokes.
  Future<CanvasDrawing> loadStrokes(String artworkId);

  /// Persists [draft] as an in-progress drawing (replace-by-id).
  ///
  /// To comply with the "Single Draft" workflow, callers should use
  /// [globalDraftId] for auto-saves.
  Future<void> saveDraft(CanvasDrawing draft);

  /// Returns the in-progress draft for [artworkId].
  ///
  /// Typically called with [globalDraftId] to restore the last session.
  Future<CanvasDrawing> loadDraft(String artworkId);

  /// Removes the in-progress draft for [artworkId].
  Future<void> deleteDraft(String artworkId);

  /// Removes the saved strokes for [artworkId].
  ///
  /// Note: this removes **strokes only** — Gallery metadata must be
  /// deleted separately (application layer).
  Future<void> deleteStrokes(String artworkId);

  /// Returns a persistent preference value by [key], or null if not found.
  Future<String?> getPreference(String key);

  /// Persists a preference [value] under [key].
  Future<void> putPreference(String key, String value);
}
