import 'package:flutter_test/flutter_test.dart';
import 'package:kids_draw_pro/features/drawing/domain/entities/coloring_page.dart';
import 'package:kids_draw_pro/features/drawing/domain/entities/coloring_page_library.dart';
import 'package:kids_draw_pro/features/drawing/infrastructure/models/drawing_models.dart';

void main() {
  group('Coloring Page Foundation Verification (Phase 7D-1)', () {
    
    test('1. Unique region IDs within every coloring page', () {
      for (final page in ColoringPageLibrary.all) {
        final regionIds = page.regions.map((r) => r.id).toList();
        final uniqueIds = regionIds.toSet();
        expect(regionIds.length, uniqueIds.length, 
          reason: 'Page ${page.id} has duplicate region IDs');
      }
    });

    test('2. Geometry serialization/deserialization round-trip', () {
      const command = GeometryCommand(
        type: GeometryCommandType.quadraticBezierTo,
        points: [0.1, 0.2, 0.3, 0.4],
      );
      
      final map = command.toMap();
      final back = GeometryCommand.fromMap(map);
      
      expect(back, command);
      expect(back.type, GeometryCommandType.quadraticBezierTo);
      expect(back.points, [0.1, 0.2, 0.3, 0.4]);

      const region = ColoringRegion(
        id: 'test_region',
        commands: [command, GeometryCommand(type: GeometryCommandType.close)],
        defaultColor: 0xFFFF0000,
      );

      final regionMap = region.toMap();
      final regionBack = ColoringRegion.fromMap(regionMap);
      expect(regionBack, region);
    });

    test('3. Color serialization/deserialization round-trip', () {
      // We use ARGB integers for coloring state
      const colorValue = 0xFF123456;
      final state = ColoringPageState(
        pageId: 'test_page',
        regionColors: const {'r1': colorValue},
      );

      final model = ColoringPageStateModel.fromEntity(state);
      expect(model.regionColors['r1'], colorValue);
      
      final back = model.toEntity();
      expect(back.regionColors['r1'], colorValue);
    });

    test('4. Unknown/missing region handling', () {
      final definition = ColoringPageLibrary.findById('001')!;
      // 'missing_region' does not exist in '001'
      final state = ColoringPageState(
        pageId: '001',
        regionColors: const {
          'region_100_100': 0xFFFF0000,
          'missing_region': 0xFF00FF00,
        },
      );

      // The app should not crash when accessing or iterating.
      final validRegionsHandled = <String>[];
      for (final region in definition.regions) {
        if (state.regionColors.containsKey(region.id)) {
          validRegionsHandled.add(region.id);
        }
      }

      // 'region_100_100' might not be in definition until discovered at runtime,
      // but the state stores it.
      expect(state.regionColors, contains('region_100_100'));
      expect(state.regionColors['missing_region'], 0xFF00FF00);
    });

    test('5. Multiple independent coloring states for the same page', () {
      final stateA = ColoringPageState(
        pageId: '001',
        regionColors: const {'region_100_100': 0xFFFF0000}, // Red
      );

      final stateB = ColoringPageState(
        pageId: '001',
        regionColors: const {'region_100_100': 0xFF0000FF}, // Blue
      );

      expect(stateA.regionColors['region_100_100'], 0xFFFF0000);
      expect(stateB.regionColors['region_100_100'], 0xFF0000FF);
      expect(stateA.pageId, stateB.pageId);
    });

    test('6. Page version persistence', () {
      final definition = ColoringPageDefinition(
        id: 'v_test',
        displayName: 'Version Test',
        category: ColoringCategory.other,
        thumbnailId: 't',
        regions: const [],
        version: 42,
      );

      final map = definition.toMap();
      expect(map['version'], 42);

      final back = ColoringPageDefinition.fromMap(map);
      expect(back.version, 42);
    });

    test('7. Category filtering returns only the requested category', () {
      final animals = ColoringPageLibrary.byCategory(ColoringCategory.animals);
      expect(animals.every((p) => p.category == ColoringCategory.animals), isTrue);
      expect(animals.any((p) => p.id == '046'), isFalse);

      final space = ColoringPageLibrary.byCategory(ColoringCategory.space);
      expect(space.every((p) => p.category == ColoringCategory.space), isTrue);
    });

    test('8. All registered page IDs remain unique', () {
      final allIds = ColoringPageLibrary.all.map((p) => p.id).toList();
      final uniqueIds = allIds.toSet();
      expect(allIds.length, uniqueIds.length, reason: 'Duplicate page IDs found in library');
    });
  });
}
