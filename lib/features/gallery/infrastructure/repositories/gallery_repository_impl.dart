import '../../../../core/errors/failure.dart';
import '../../../../core/errors/failure_mapper.dart';
import '../../domain/entities/gallery_item.dart';
import '../../domain/repositories/gallery_repository.dart';
import '../datasources/gallery_datasource.dart';

/// Concrete [GalleryRepository] (Feature-04).
///
/// Coordinates artwork metadata persistence through [GalleryDatasource].
/// Maps all infrastructure exceptions to [Failure] variants (ETS-10).
class GalleryRepositoryImpl implements GalleryRepository {
  const GalleryRepositoryImpl({required GalleryDatasource datasource})
      : _datasource = datasource;

  final GalleryDatasource _datasource;

  @override
  Future<List<GalleryItem>> getItems({
    int offset = 0, 
    int limit = 50,
    bool includeDrafts = true,
  }) async {
    try {
      final allItems = await _datasource.getItems();
      // Apply manual paging on the returned list
      return allItems.skip(offset).take(limit).toList();
    } on Object catch (error) {
      throw FailureMapper.toFailure(error);
    }
  }

  @override
  Future<GalleryItem> getItemById(String artworkId) async {
    try {
      return await _datasource.getItemById(artworkId);
    } on Object catch (error) {
      throw FailureMapper.toFailure(error);
    }
  }

  @override
  Future<void> addItem(GalleryItem item) async {
    try {
      await _datasource.putItem(item);
    } on Object catch (error) {
      throw FailureMapper.toFailure(error);
    }
  }

  @override
  Future<void> updateItem(GalleryItem item) async {
    try {
      await _datasource.putItem(item);
    } on Object catch (error) {
      throw FailureMapper.toFailure(error);
    }
  }

  @override
  Future<void> removeItem(String artworkId) async {
    try {
      await _datasource.removeItem(artworkId);
    } on Object catch (error) {
      throw FailureMapper.toFailure(error);
    }
  }

  @override
  Future<List<GalleryItem>> getRecent({
    int limit = 10,
    bool includeDrafts = true,
  }) async {
    try {
      final items = await _datasource.getItems();
      return items.take(limit).toList();
    } on Object catch (error) {
      throw FailureMapper.toFailure(error);
    }
  }
}
