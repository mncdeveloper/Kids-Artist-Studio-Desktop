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

  group('Background Tool (Feature-07A)', () {
    test('initial state has plain white background', () {
      final state = container.read(drawingControllerProvider);
      expect(state.selectedBackgroundId, 'bg_white');
    });

    test('setBackground updates state and canvas', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing('art-123');
      
      controller.setBackground('bg_soft_blue');
      
      final state = container.read(drawingControllerProvider);
      expect(state.selectedBackgroundId, 'bg_soft_blue');
      expect(state.canvas?.backgroundId, 'bg_soft_blue');
      expect(state.isDirty, isTrue);
    });

    test('undo restores previous background', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing('art-123');
      
      controller.setBackground('bg_soft_blue');
      expect(container.read(drawingControllerProvider).selectedBackgroundId, 'bg_soft_blue');
      
      controller.undo();
      expect(container.read(drawingControllerProvider).selectedBackgroundId, 'bg_white');
    });

    test('redo restores background change', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing('art-123');
      
      controller.setBackground('bg_soft_blue');
      controller.undo();
      controller.redo();
      
      expect(container.read(drawingControllerProvider).selectedBackgroundId, 'bg_soft_blue');
    });
  });
}
