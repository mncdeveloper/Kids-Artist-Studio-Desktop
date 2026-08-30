import 'package:flutter_test/flutter_test.dart';
import 'package:kids_draw_pro/features/drawing/domain/entities/canvas_drawing.dart';
import 'package:kids_draw_pro/features/drawing/domain/entities/stamp_library.dart';

void main() {
  group('StampLibrary (Feature-05B)', () {
    test('all starter stamps are registered', () {
      expect(StampLibrary.all.length, 40);
    });

    test('every stamp has a unique stable ID (type)', () {
      final types = StampLibrary.all.map((s) => s.type).toSet();
      expect(types.length, 40);
    });

    test('getByCategory returns correct stamps', () {
      final animals = StampLibrary.getByCategory(StampCategory.animals);
      expect(animals.every((s) => s.category == StampCategory.animals), isTrue);
      expect(animals.length, 10);

      final nature = StampLibrary.getByCategory(StampCategory.nature);
      expect(nature.length, 10);

      final fun = StampLibrary.getByCategory(StampCategory.fun);
      expect(fun.length, 12);

      final vehicles = StampLibrary.getByCategory(StampCategory.vehicles);
      expect(vehicles.length, 8);
    });

    test('getDefinition returns correct metadata', () {
      final dog = StampLibrary.getDefinition(StampType.dog);
      expect(dog.name, 'Dog');
      expect(dog.emoji, '🐶');
      expect(dog.category, StampCategory.animals);
    });

    test('starter pack contains all catalog stamps', () {
      final starterPack = StampLibrary.packs.firstWhere((p) => p.id == 'starter');
      expect(starterPack.stamps.length, 40);
    });
  });
}
