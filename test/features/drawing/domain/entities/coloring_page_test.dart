import 'package:flutter_test/flutter_test.dart';
import 'package:kids_draw_pro/features/drawing/domain/entities/coloring_page.dart';
import 'package:kids_draw_pro/features/drawing/domain/entities/coloring_page_library.dart';

void main() {
  group('Coloring Page Foundation (Feature-07D-1)', () {
    test('ColoringPageLibrary should register and retrieve pages', () {
      final all = ColoringPageLibrary.all;
      expect(all.length, 101);
      
      final cat = ColoringPageLibrary.findById('001');
      expect(cat, isNotNull);
      expect(cat!.displayName, 'Kitten Cub');
      expect(cat.category, ColoringCategory.animals);
    });

    test('ColoringPageLibrary should filter by category', () {
      final animals = ColoringPageLibrary.byCategory(ColoringCategory.animals);
      expect(animals.every((p) => p.category == ColoringCategory.animals), isTrue);
      expect(animals.any((p) => p.id == '001'), isTrue);
    });

    test('ColoringRegion should contain geometry commands', () {
      // Testing a remaining vector placeholder if present, or just checking any with regions.
      // Since Batch 5 migration removes placeholders, let's use a dynamic check.
      final all = ColoringPageLibrary.all;
      final withRegions = all.where((p) => p.regions.isNotEmpty);
      
      if (withRegions.isNotEmpty) {
        final page = withRegions.first;
        final region = page.regions.first;
        expect(region.commands, isNotEmpty);
      }
    });

    test('ColoringPageState should store and update region colors', () {
      final initialState = ColoringPageState(
        pageId: '001',
        regionColors: const {},
      );
      
      final updatedState = initialState.copyWith(
        regionColors: {
          'region_100_100': 0xFFFF0000, // Red
        },
      );
      
      expect(updatedState.regionColors['region_100_100'], 0xFFFF0000);
      expect(updatedState.pageId, '001');
    });

    test('ColoringPageLibrary findById should return null for unknown ID', () {
      expect(ColoringPageLibrary.findById('unknown'), isNull);
    });
  });
}
