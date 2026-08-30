import 'package:flutter_test/flutter_test.dart';
import 'package:kids_draw_pro/features/learn/domain/entities/lesson.dart';
import 'package:kids_draw_pro/features/learn/domain/entities/lesson_catalog.dart';

void main() {
  group('LessonCatalog Content Validation (Phase 8A-2)', () {
    test('Exactly 3 initial categories exist with correct metadata', () {
      final categories = LessonCatalog.getCategories();
      expect(categories.length, 3);
      
      final ids = categories.map((c) => c.id).toList();
      expect(ids, containsAll(['animals', 'nature', 'vehicles']));
      
      for (final cat in categories) {
        expect(cat.title.isNotEmpty, isTrue);
        expect(cat.sortOrder, greaterThan(0));
      }
    });

    test('Exactly 20 lessons exist across all categories', () {
      final allLessons = LessonCatalog.getAllLessons();
      expect(allLessons.length, 20);
    });

    test('Lessons are correctly mapped to their categories', () {
      final animals = LessonCatalog.getLessonsForCategory('animals');
      expect(animals.length, 9);
      expect(animals.any((l) => l.id == 'cat'), isTrue);
      expect(animals.any((l) => l.id == 'dog'), isTrue);
      expect(animals.any((l) => l.id == 'lion'), isTrue);
      expect(animals.any((l) => l.id == 'elephant'), isTrue);

      final nature = LessonCatalog.getLessonsForCategory('nature');
      expect(nature.length, 6);
      expect(nature.any((l) => l.id == 'tree'), isTrue);
      expect(nature.any((l) => l.id == 'flower'), isTrue);
      expect(nature.any((l) => l.id == 'sun_lesson'), isTrue);

      final vehicles = LessonCatalog.getLessonsForCategory('vehicles');
      expect(vehicles.length, 5);
      expect(vehicles.any((l) => l.id == 'car_lesson'), isTrue);
      expect(vehicles.any((l) => l.id == 'rocket_lesson'), isTrue);
      expect(vehicles.any((l) => l.id == 'boat'), isTrue);
    });

    test('All lessons have valid metadata and structured steps', () {
      final allLessons = LessonCatalog.getAllLessons();
      final categoryIds = LessonCatalog.getCategories().map((c) => c.id).toSet();
      final lessonIds = <String>{};

      for (final lesson in allLessons) {
        // Unique ID
        expect(lessonIds.contains(lesson.id), isFalse, reason: 'Duplicate ID: ${lesson.id}');
        lessonIds.add(lesson.id);

        // Metadata
        expect(lesson.title.isNotEmpty, isTrue);
        expect(lesson.description.isNotEmpty, isTrue);
        expect(categoryIds.contains(lesson.categoryId), isTrue);
        expect(lesson.estimatedMinutes, greaterThan(0));
        
        // Steps
        expect(lesson.steps.isNotEmpty, isTrue, reason: 'Lesson ${lesson.id} has no steps');
        
        int lastStep = 0;
        for (final step in lesson.steps) {
          expect(step.stepNumber, lastStep + 1);
          expect(step.title.isNotEmpty, isTrue);
          expect(step.instruction.isNotEmpty, isTrue);
          lastStep = step.stepNumber;
        }
      }
    });

    test('getLessonById returns the correct lesson or null', () {
      final cat = LessonCatalog.getLessonById('cat');
      expect(cat, isNotNull);
      expect(cat!.title, 'How to Draw a Cat');

      final unknown = LessonCatalog.getLessonById('dragon');
      expect(unknown, isNull);
    });
  });
}
