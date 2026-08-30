import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:kids_draw_pro/core/constants/hive_box_names.dart';
import 'package:kids_draw_pro/core/exceptions/app_exception.dart';
import 'package:kids_draw_pro/features/gallery/domain/entities/gallery_item.dart';
import 'package:kids_draw_pro/features/gallery/infrastructure/datasources/hive_gallery_datasource.dart';
import 'package:kids_draw_pro/features/gallery/infrastructure/models/gallery_model.dart';
import '../../../../support/support.dart';

void main() {
  useTempHive();

  late HiveGalleryDatasource datasource;

  setUpAll(() {
    Hive.registerAdapter(GalleryItemModelAdapter());
  });

  setUp(() {
    datasource = const HiveGalleryDatasource();
  });

  tearDown(() async {
    await Hive.deleteBoxFromDisk(HiveBoxNames.galleryArtworks);
  });

  group('HiveGalleryDatasource (Feature-04 Phase 1)', () {
    final tItem = GalleryItem(
      artworkId: 'art-1',
      title: 'Drawing 1',
      thumbnailPath: 'path1',
      updatedAt: DateTime(2026),
    );

    test('putItem and getItems persistence', () async {
      await datasource.putItem(tItem);
      
      final result = await datasource.getItems();
      
      expect(result, [tItem]);
    });

    test('getItems returns sorted newest-first', () async {
      final older = tItem;
      final newer = tItem.copyWith(artworkId: 'art-2', updatedAt: DateTime(2027));
      
      await datasource.putItem(older);
      await datasource.putItem(newer);
      
      final result = await datasource.getItems();
      
      expect(result, [newer, older]);
    });

    test('getItemById returns item', () async {
      await datasource.putItem(tItem);
      
      final result = await datasource.getItemById('art-1');
      
      expect(result, tItem);
    });

    test('getItemById throws CacheException when not found', () async {
      await expectLater(
        datasource.getItemById('missing'),
        throwsA(isA<CacheException>()),
      );
    });

    test('removeItem removes item from box', () async {
      await datasource.putItem(tItem);
      await datasource.removeItem('art-1');
      
      final items = await datasource.getItems();
      expect(items, isEmpty);
    });
  });
}

extension on GalleryItem {
  GalleryItem copyWith({String? artworkId, DateTime? updatedAt}) => GalleryItem(
        artworkId: artworkId ?? this.artworkId,
        title: title,
        thumbnailPath: thumbnailPath,
        updatedAt: updatedAt ?? this.updatedAt,
      );
}
