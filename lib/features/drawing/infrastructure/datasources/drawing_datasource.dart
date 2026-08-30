import '../../../../core/exceptions/app_exception.dart';
import '../../domain/entities/canvas_drawing.dart';

/// Contract for the Drawing feature's data source (ETS-10).
///
///   UI → Controller → DrawingRepository → DrawingDatasource → storage
///
/// Wiring rules (frozen): a repository may depend on this datasource;
/// nothing above the repository layer may touch it, and the datasource
/// must never expose Hive internals — concrete implementations wrap
/// storage and throw `AppException` subtypes on failure (ETS-06 contract).
///
/// The method surface below is approved by the ETS-10 Repository
/// Architecture milestone. The datasource owns the `drawing_strokes` and
/// `drawing_drafts` boxes and performs no business logic.
abstract interface class DrawingDatasource {
  /// Returns all strokes rows for [artworkId], or throws a not-found
  /// [AppException] when none exist.
  Future<CanvasDrawing> getStrokes(String artworkId);

  /// Persists (insert-or-replace) the strokes row for
  /// [CanvasDrawing.artworkId].
  Future<void> putStrokes(CanvasDrawing canvas);

  /// Removes the strokes row for [artworkId], throwing a not-found
  /// [AppException] when it does not exist.
  Future<void> deleteStrokes(String artworkId);

  /// Returns the draft row for [artworkId], or throws a not-found
  /// [AppException] when none exist.
  Future<CanvasDrawing> getDraft(String artworkId);

  /// Persists (insert-or-replace) the draft row for
  /// [CanvasDrawing.artworkId].
  Future<void> putDraft(CanvasDrawing draft);

  /// Removes the draft row for [artworkId], throwing a not-found
  /// [AppException] when it does not exist.
  Future<void> deleteDraft(String artworkId);

  /// Returns a persistent preference value by [key], or null if not found.
  Future<String?> getPreference(String key);

  /// Persists a preference [value] under [key].
  Future<void> putPreference(String key, String value);
}
