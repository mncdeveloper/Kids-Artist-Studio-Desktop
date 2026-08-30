import '../../../../core/errors/failure.dart';
import '../entities/gallery_item.dart';
import '../errors/gallery_failures.dart';

/// Contract for the Gallery feature's data access (ETS-10).
///
///   UI → GalleryController → GalleryRepository → GalleryDatasource → storage
///
/// Wiring rules (frozen): a controller may depend on this repository; the
/// repository may depend on datasources and services — never the other way
/// around, and never on Hive/storage directly.
///
/// The method surface below is approved by the ETS-10 Repository
/// Architecture milestone. The Gallery owns **metadata only** — stroke
/// payloads live in the Drawing feature (dual-write coordinated at the
/// application layer). Ordering is by `updatedAt` descending.
abstract interface class GalleryRepository {
  /// Returns the gallery items, newest-first, for a paged view.
  ///
  /// [offset] and [limit] implement paging (limit default 50, max 200).
  /// [includeDrafts] allows showing in-progress drawings (default true).
  /// Returns an empty list when there is nothing to show yet. Throws
  /// [StorageFailure] on unexpected infrastructure errors.
  Future<List<GalleryItem>> getItems({
    int offset = 0, 
    int limit = 50,
    bool includeDrafts = true,
  });

  /// Returns the gallery item with [artworkId], or throws
  /// [GalleryItemNotFoundFailure] when no such item exists.
  Future<GalleryItem> getItemById(String artworkId);

  /// Inserts [item] (creating it) into the gallery.
  ///
  /// Requires a unique [GalleryItem.artworkId]. Throws [StorageFailure]
  /// on unexpected infrastructure errors.
  Future<void> addItem(GalleryItem item);

  /// Replaces the existing item with [item], throwing
  /// [GalleryItemNotFoundFailure] when no such item exists.
  Future<void> updateItem(GalleryItem item);

  /// Removes the gallery item with [artworkId], throwing
  /// [GalleryItemNotFoundFailure] when no such item exists.
  ///
  /// Note: this removes **metadata only** — the Drawing feature owns the
  /// stroke payload and must delete it separately (application layer).
  Future<void> removeItem(String artworkId);

  /// Returns the [limit] most recently updated items (the dashboard strip).
  ///
  /// Equivalent to [getItems] with `offset: 0`.
  Future<List<GalleryItem>> getRecent({
    int limit = 10,
    bool includeDrafts = true,
  });
}
