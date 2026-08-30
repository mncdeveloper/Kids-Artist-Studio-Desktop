import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:kids_draw_pro/core/errors/failure.dart';
import 'package:kids_draw_pro/core/exceptions/app_exception.dart';
import 'package:kids_draw_pro/features/gallery/domain/entities/gallery_item.dart';
import 'package:kids_draw_pro/features/gallery/infrastructure/datasources/gallery_datasource.dart';
import 'package:kids_draw_pro/features/gallery/infrastructure/repositories/gallery_repository_impl.dart';

class MockGalleryDatasource extends Mock implements GalleryDatasource {}

void main() {
  late MockGalleryDatasource mockDatasource;
  late GalleryRepositoryImpl repository;

  setUp(() {
    mockDatasource = MockGalleryDatasource();
    repository = GalleryRepositoryImpl(datasource: mockDatasource);
  });

  group('GalleryRepositoryImpl (Feature-04 Phase 1)', () {
    final tItem = GalleryItem(
      artworkId: 'art-1',
      title: 'Drawing 1',
      thumbnailPath: 'path1',
      updatedAt: DateTime(2026),
    );

    test('getItems delegates to datasource and returns paged results', () async {
      final items = [tItem, tItem.copyWith(artworkId: 'art-2')];
      when(() => mockDatasource.getItems()).thenAnswer((_) async => items);

      final result = await repository.getItems(offset: 0, limit: 1);

      expect(result, [tItem]);
      verify(() => mockDatasource.getItems()).called(1);
    });

    test('getItemById returns item from datasource', () async {
      when(() => mockDatasource.getItemById(any())).thenAnswer((_) async => tItem);

      final result = await repository.getItemById('art-1');

      expect(result, tItem);
      verify(() => mockDatasource.getItemById('art-1')).called(1);
    });

    test('addItem delegates to datasource.putItem', () async {
      when(() => mockDatasource.putItem(any())).thenAnswer((_) async {});

      await repository.addItem(tItem);

      verify(() => mockDatasource.putItem(tItem)).called(1);
    });

    test('removeItem delegates to datasource.removeItem', () async {
      when(() => mockDatasource.removeItem(any())).thenAnswer((_) async {});

      await repository.removeItem('art-1');

      verify(() => mockDatasource.removeItem('art-1')).called(1);
    });

    test('getRecent returns first N items', () async {
      final items = [tItem, tItem.copyWith(artworkId: 'art-2')];
      when(() => mockDatasource.getItems()).thenAnswer((_) async => items);

      final result = await repository.getRecent(limit: 1);

      expect(result, [tItem]);
    });

    test('maps CacheException to NotFoundFailure', () async {
      when(() => mockDatasource.getItemById(any()))
          .thenThrow(const CacheException('not found'));

      await expectLater(
        repository.getItemById('art-1'),
        throwsA(isA<NotFoundFailure>()),
      );
    });
  });

  setUpAll(() {
    registerFallbackValue(GalleryItem(
      artworkId: '',
      title: '',
      thumbnailPath: '',
      updatedAt: DateTime.now(),
    ));
  });
}

extension on GalleryItem {
  GalleryItem copyWith({String? artworkId}) => GalleryItem(
        artworkId: artworkId ?? this.artworkId,
        title: title,
        thumbnailPath: thumbnailPath,
        updatedAt: updatedAt,
      );
}
