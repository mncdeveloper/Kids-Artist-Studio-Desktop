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

  group('Fill Tool (Feature-07B)', () {
    test('can switch to fill tool', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.setTool(DrawingTool.fill);
      
      expect(container.read(drawingControllerProvider).selectedTool, DrawingTool.fill);
      expect(container.read(drawingControllerProvider).isToolPanelExpanded, isTrue);
    });

    testWidgets('applyFill handles basic boundary rendering and state update', (tester) async {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing('art-123');
      controller.setTool(DrawingTool.fill);
      controller.setColor(0xFFFF0000); // Red

      controller.addStroke(const StrokeElement(
        id: 'boundary',
        color: 0xFF000000,
        size: 5,
        tool: 'brush',
        points: [10, 10, 10, 100, 100, 100, 100, 10, 10, 10], 
      ));

      // Use runAsync for operations that need real async (like toImage)
      await tester.runAsync(() async {
        await controller.applyFill(const Offset(50, 50), const Size(200, 200));
      });

      final state = container.read(drawingControllerProvider);
      expect(state.isLoading, isFalse);
      
      // Allow auto-save timer to fire or be cleaned up
      await tester.pump(const Duration(seconds: 3));
    });
  });
}
