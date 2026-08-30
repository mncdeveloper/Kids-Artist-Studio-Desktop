import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:kids_draw_pro/app/providers/repository_providers.dart';
import 'package:kids_draw_pro/features/drawing/application/state/drawing_state.dart';
import 'package:kids_draw_pro/features/drawing/domain/entities/canvas_drawing.dart';
import 'package:kids_draw_pro/features/drawing/domain/repositories/drawing_repository.dart';
import 'package:kids_draw_pro/features/drawing/presentation/controllers/drawing_controller.dart';
import '../../../../support/support.dart';

class MockDrawingRepository extends Mock implements DrawingRepository {}

void main() {
  late MockDrawingRepository mockRepository;
  late ProviderContainer container;

  setUpAll(() {
    registerFallbackValue(CanvasDrawing(
      artworkId: '',
      updatedAt: DateTime.now(),
    ));
  });

  setUp(() {
    mockRepository = MockDrawingRepository();
    when(() => mockRepository.getPreference(any())).thenAnswer((_) async => null);
    when(() => mockRepository.putPreference(any(), any())).thenAnswer((_) async {});
    container = createTestContainer(overrides: [
      RepositoryProviders.drawingRepository.overrideWithValue(mockRepository),
    ]);
  });

  group('Stamp Tool (Feature-05A)', () {
    test('can switch to stamp tool and select stamp type', () {
      final controller = container.read(drawingControllerProvider.notifier);
      
      controller.setTool(DrawingTool.stamps);
      expect(container.read(drawingControllerProvider).selectedTool, DrawingTool.stamps);
      
      controller.setStamp(StampType.rocket);
      expect(container.read(drawingControllerProvider).selectedStamp, StampType.rocket);
    });

    test('addStamp creates stamp element at specific position', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing('art-123');
      controller.setTool(DrawingTool.stamps);
      controller.setStamp(StampType.dog);
      
      controller.addStamp(const Offset(100, 100));
      
      final state = container.read(drawingControllerProvider);
      expect(state.canvas?.elements.length, 1);
      expect(state.canvas?.elements.first, isA<StampElement>());
      
      final stamp = state.canvas?.elements.first as StampElement;
      expect(stamp.stampType, StampType.dog);
      expect(stamp.x, 100);
      expect(stamp.y, 100);
      expect(state.isDirty, isTrue);
    });

    test('undo removes placed stamp', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing('art-123');
      
      controller.addStamp(Offset.zero);
      expect(container.read(drawingControllerProvider).canvas?.elements.length, 1);
      
      controller.undo();
      expect(container.read(drawingControllerProvider).canvas?.elements, isEmpty);
    });

    test('redo restores placed stamp', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing('art-123');
      
      controller.addStamp(Offset.zero);
      controller.undo();
      controller.redo();
      
      expect(container.read(drawingControllerProvider).canvas?.elements.length, 1);
      expect(container.read(drawingControllerProvider).canvas?.elements.first, isA<StampElement>());
    });
  });
}
