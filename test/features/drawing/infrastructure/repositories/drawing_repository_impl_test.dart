import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:kids_draw_pro/core/exceptions/app_exception.dart';
import 'package:kids_draw_pro/core/errors/failure.dart';
import 'package:kids_draw_pro/features/drawing/domain/entities/canvas_drawing.dart';
import 'package:kids_draw_pro/features/drawing/infrastructure/datasources/drawing_datasource.dart';
import 'package:kids_draw_pro/features/drawing/infrastructure/repositories/drawing_repository_impl.dart';

class MockDrawingDatasource extends Mock implements DrawingDatasource {}

void main() {
  late MockDrawingDatasource mockDatasource;
  late DrawingRepositoryImpl repository;

  setUpAll(() {
    registerFallbackValue(CanvasDrawing(
      artworkId: '',
      updatedAt: DateTime.now(),
    ));
  });

  setUp(() {
    mockDatasource = MockDrawingDatasource();
    repository = DrawingRepositoryImpl(datasource: mockDatasource);
  });

  group('DrawingRepositoryImpl (Feature-03 Phase 1 - Updated for Elements)', () {
    final tDrawing = CanvasDrawing(
      artworkId: 'art-123',
      updatedAt: DateTime(2026),
      elements: const [
        StrokeElement(id: 's1', color: 0xFF000000, size: 4.0, tool: 'brush', points: [0.0, 0.0, 1.0, 1.0], isEraser: false),
        ShapeElement(id: 'sh1', color: 0xFFFF0000, size: 2.0, type: ShapeType.rectangle, startX: 0, startY: 0, endX: 10, endY: 10),
      ],
    );

    test('saveStrokes delegates to datasource.putStrokes', () async {
      when(() => mockDatasource.putStrokes(any())).thenAnswer((_) async {});

      await repository.saveStrokes(tDrawing);

      verify(() => mockDatasource.putStrokes(tDrawing)).called(1);
    });

    test('loadStrokes returns drawing from datasource', () async {
      when(() => mockDatasource.getStrokes(any())).thenAnswer((_) async => tDrawing);

      final result = await repository.loadStrokes('art-123');

      expect(result, tDrawing);
      verify(() => mockDatasource.getStrokes('art-123')).called(1);
    });

    test('loadStrokes maps CacheException to NotFoundFailure', () async {
      when(() => mockDatasource.getStrokes(any())).thenThrow(const CacheException('Not found'));

      expect(() => repository.loadStrokes('invalid'), throwsA(isA<NotFoundFailure>()));
    });

    test('saveDraft delegates to datasource.putDraft', () async {
      when(() => mockDatasource.putDraft(any())).thenAnswer((_) async {});

      await repository.saveDraft(tDrawing);

      verify(() => mockDatasource.putDraft(tDrawing)).called(1);
    });

    test('loadDraft returns drawing from datasource', () async {
      when(() => mockDatasource.getDraft(any())).thenAnswer((_) async => tDrawing);

      final result = await repository.loadDraft('draft-id');

      expect(result, tDrawing);
      verify(() => mockDatasource.getDraft('draft-id')).called(1);
    });

    test('deleteDraft delegates to datasource.deleteDraft', () async {
      when(() => mockDatasource.deleteDraft(any())).thenAnswer((_) async {});

      await repository.deleteDraft('draft-id');

      verify(() => mockDatasource.deleteDraft('draft-id')).called(1);
    });

    test('deleteStrokes delegates to datasource.deleteStrokes', () async {
      when(() => mockDatasource.deleteStrokes(any())).thenAnswer((_) async {});

      await repository.deleteStrokes('art-123');

      verify(() => mockDatasource.deleteStrokes('art-123')).called(1);
    });

    test('getPreference returns value from datasource', () async {
      when(() => mockDatasource.getPreference('key')).thenAnswer((_) async => 'value');

      final result = await repository.getPreference('key');

      expect(result, 'value');
      verify(() => mockDatasource.getPreference('key')).called(1);
    });

    test('putPreference delegates to datasource.putPreference', () async {
      when(() => mockDatasource.putPreference('key', 'value')).thenAnswer((_) async {});

      await repository.putPreference('key', 'value');

      verify(() => mockDatasource.putPreference('key', 'value')).called(1);
    });
  });
}
