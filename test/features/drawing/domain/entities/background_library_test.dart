import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kids_draw_pro/features/drawing/domain/entities/background_library.dart';

void main() {
  group('BackgroundLibrary (Feature-07A)', () {
    test('all backgrounds are registered (approx 32-40)', () {
      expect(BackgroundLibrary.all.length, greaterThanOrEqualTo(32));
    });

    test('every background has a unique stable ID', () {
      final ids = BackgroundLibrary.all.map((b) => b.id).toSet();
      expect(ids.length, BackgroundLibrary.all.length);
    });

    test('byCategory returns correct backgrounds', () {
      final colors = BackgroundLibrary.byCategory(BackgroundCategory.colors);
      expect(colors.every((b) => b.category == BackgroundCategory.colors), isTrue);
      expect(colors.length, greaterThan(0));
    });

    test('findById returns correct definition', () {
      final white = BackgroundLibrary.findById('bg_white');
      expect(white.name, 'White');
      expect(white.type, BackgroundType.color);
      expect(white.color, Colors.white);
    });

    test('defaultId is valid', () {
      final def = BackgroundLibrary.findById(BackgroundLibrary.defaultId);
      expect(def.id, BackgroundLibrary.defaultId);
    });
  });
}
