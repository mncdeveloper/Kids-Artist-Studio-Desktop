import 'package:hive_flutter/hive_flutter.dart';

import '../../../../core/constants/hive_box_names.dart';
import '../../../../core/exceptions/app_exception.dart';
import '../../domain/entities/gallery_item.dart';
import '../models/gallery_model.dart';
import 'gallery_datasource.dart';

/// Hive-backed [GalleryDatasource] (Feature-04).
///
/// Owns the `gallery_artworks` box. Operations use the `artworkId` as the key.
class HiveGalleryDatasource implements GalleryDatasource {
  const HiveGalleryDatasource();

  Future<Box<dynamic>> _openBox() async {
    if (Hive.isBoxOpen(HiveBoxNames.galleryArtworks)) {
      return Hive.box<dynamic>(HiveBoxNames.galleryArtworks);
    }
    return await Hive.openBox<dynamic>(HiveBoxNames.galleryArtworks);
  }

  @override
  Future<List<GalleryItem>> getItems() async {
    try {
      final box = await _openBox();
      final items = box.values.whereType<GalleryItemModel>().map((m) => m.toEntity()).toList();
      
      // Sort newest-first (updatedAt descending)
      items.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
      
      return items;
    } on AppException {
      rethrow;
    } on Object catch (error) {
      throw DataSourceException(
        'Failed to read gallery items.',
        cause: error,
      );
    }
  }

  @override
  Future<GalleryItem> getItemById(String artworkId) async {
    try {
      final box = await _openBox();
      final stored = box.get(artworkId);

      if (stored is! GalleryItemModel) {
        throw CacheException('No gallery item found for artworkId: $artworkId');
      }
      return stored.toEntity();
    } on AppException {
      rethrow;
    } on Object catch (error) {
      throw DataSourceException(
        'Failed to read gallery item for $artworkId.',
        cause: error,
      );
    }
  }

  @override
  Future<void> putItem(GalleryItem item) async {
    try {
      final box = await _openBox();
      await box.put(
        item.artworkId,
        GalleryItemModel.fromEntity(item),
      );
    } on AppException {
      rethrow;
    } on Object catch (error) {
      throw DataSourceException(
        'Failed to write gallery item for ${item.artworkId}.',
        cause: error,
      );
    }
  }

  @override
  Future<void> removeItem(String artworkId) async {
    try {
      final box = await _openBox();
      if (!box.containsKey(artworkId)) {
        throw CacheException('No gallery item to remove for artworkId: $artworkId');
      }
      await box.delete(artworkId);
    } on AppException {
      rethrow;
    } on Object catch (error) {
      throw DataSourceException(
        'Failed to remove gallery item for $artworkId.',
        cause: error,
      );
    }
  }
}
