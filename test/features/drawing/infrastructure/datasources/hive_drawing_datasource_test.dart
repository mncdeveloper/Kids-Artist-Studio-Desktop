import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:mocktail/mocktail.dart';

import 'package:kids_draw_pro/core/exceptions/app_exception.dart';
import 'package:kids_draw_pro/features/drawing/domain/entities/canvas_drawing.dart';
import 'package:kids_draw_pro/features/drawing/infrastructure/datasources/hive_drawing_datasource.dart';
import 'package:kids_draw_pro/features/drawing/infrastructure/models/drawing_models.dart';

class MockBox<T> extends Mock implements Box<T> {}

void main() {
  late MockBox<dynamic> mockStrokesBox;
  late MockBox<dynamic> mockDraftsBox;
  late HiveDrawingDatasource datasource;

  setUpAll(() {
    registerFallbackValue(CanvasDrawing(
      artworkId: '',
      updatedAt: DateTime.now(),
    ));
    registerFallbackValue(const CanvasDrawingModel(
      artworkId: '',
      updatedAt: 0,
      elements: [],
    ));
  });

  setUp(() {
    mockStrokesBox = MockBox<dynamic>();
    mockDraftsBox = MockBox<dynamic>();
    datasource = HiveDrawingDatasource(
      strokesBox: mockStrokesBox,
      draftsBox: mockDraftsBox,
    );
  });

  group('HiveDrawingDatasource (Feature-03 Phase 1 - Updated for Elements)', () {
    final tDrawing = CanvasDrawing(
      artworkId: 'art-123',
      updatedAt: DateTime(2026),
      elements: const [
        StrokeElement(id: 's1', color: 0xFF000000, size: 4.0, tool: 'brush', points: [0.0, 0.0, 1.0, 1.0], isEraser: false),
        ShapeElement(id: 'sh1', color: 0xFFFF0000, size: 2.0, type: ShapeType.star, startX: 0, startY: 0, endX: 50, endY: 50),
      ],
    );

    final tModel = CanvasDrawingModel.fromEntity(tDrawing);

    test('putStrokes and getStrokes persistence', () async {
      when(() => mockStrokesBox.put(any(), any())).thenAnswer((_) async {});
      when(() => mockStrokesBox.get(any())).thenReturn(tModel);

      await datasource.putStrokes(tDrawing);
      final result = await datasource.getStrokes('art-123');

      expect(result, tDrawing);
      verify(() => mockStrokesBox.put('art-123', any())).called(1);
    });

    test('getStrokes throws CacheException when not found', () async {
      when(() => mockStrokesBox.get(any())).thenReturn(null);

      expect(() => datasource.getStrokes('invalid'), throwsA(isA<CacheException>()));
    });

    test('deleteStrokes removes item from box', () async {
      when(() => mockStrokesBox.containsKey(any())).thenReturn(true);
      when(() => mockStrokesBox.delete(any())).thenAnswer((_) async {});

      await datasource.deleteStrokes('art-123');

      verify(() => mockStrokesBox.delete('art-123')).called(1);
    });

    test('putDraft and getDraft persistence', () async {
      when(() => mockDraftsBox.put(any(), any())).thenAnswer((_) async {});
      when(() => mockDraftsBox.get(any())).thenReturn(tModel);

      await datasource.putDraft(tDrawing);
      final result = await datasource.getDraft('art-123');

      expect(result, tDrawing);
      verify(() => mockDraftsBox.put('art-123', any())).called(1);
    });

    test('deleteDraft removes item from box', () async {
      when(() => mockDraftsBox.containsKey(any())).thenReturn(true);
      when(() => mockDraftsBox.delete(any())).thenAnswer((_) async {});

      await datasource.deleteDraft('art-123');

      verify(() => mockDraftsBox.delete('art-123')).called(1);
    });
  });
}
