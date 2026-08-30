import '../../../../core/exceptions/app_exception.dart';
import '../../domain/entities/gallery_item.dart';

/// Contract for the Gallery feature's data source (ETS-10).
///
///   UI → Controller → GalleryRepository → GalleryDatasource → storage
///
/// Wiring rules (frozen): a repository may depend on this datasource;
/// nothing above the repository layer may touch it, and the datasource
/// must never expose Hive internals — concrete implementations wrap
/// storage and throw `AppException` subtypes on failure (ETS-06 contract).
///
/// The method surface below is approved by the ETS-10 Repository
/// Architecture milestone. The datasource is a thin typed wrapper around
/// the `gallery_artworks` box; it performs no business logic.
abstract interface class GalleryDatasource {
  /// Returns all persisted rows, newest-first. Empty when nothing exists.
  /// Throws a `CacheException`-style [AppException] on infrastructure
  /// errors.
  Future<List<GalleryItem>> getItems();

  /// Returns the row with [artworkId], or throws a not-found
  /// [AppException] when it does not exist.
  Future<GalleryItem> getItemById(String artworkId);

  /// Inserts or replaces the row for [GalleryItem.artworkId].
  Future<void> putItem(GalleryItem item);

  /// Removes the row with [artworkId], throwing a not-found
  /// [AppException] when it does not exist.
  Future<void> removeItem(String artworkId);
}
