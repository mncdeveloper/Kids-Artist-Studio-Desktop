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

  group('Text Tool (Feature-07C Fix 2)', () {
    test('switching to text tool immediately creates a temporary text element and expands panel', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing('art-123');
      
      controller.setTool(DrawingTool.text);
      
      final state = container.read(drawingControllerProvider);
      expect(state.selectedTool, DrawingTool.text);
      expect(state.canvas?.elements.length, 1);
      expect(state.canvas?.elements.first, isA<TextElement>());
      expect(state.editingTextId, isNotNull);
      expect(state.isToolPanelExpanded, isTrue);
    });

    test('updateText modifies the live temporary element without pushing to undo stack', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing('art-123');
      controller.setTool(DrawingTool.text);
      
      final initialStackLength = container.read(drawingControllerProvider).undoStack.length;
      final id = container.read(drawingControllerProvider).editingTextId!;
      
      controller.updateText(id, 'Live Typing');
      
      final state = container.read(drawingControllerProvider);
      final text = state.canvas!.elements.first as TextElement;
      expect(text.text, 'Live Typing');
      expect(state.undoStack.length, initialStackLength); // No push yet
    });

    test('finalizeText commits to undo stack and collapses panel', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing('art-123');
      controller.setTool(DrawingTool.text);
      final id = container.read(drawingControllerProvider).editingTextId!;
      controller.updateText(id, 'Finished');
      
      final initialStackLength = container.read(drawingControllerProvider).undoStack.length;
      
      controller.finalizeText();
      
      final state = container.read(drawingControllerProvider);
      expect(state.undoStack.length, initialStackLength + 1);
      expect(state.editingTextId, isNull);
      expect(state.isToolPanelExpanded, isFalse);
    });

    test('finalizeText removes element if text is empty', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing('art-123');
      controller.setTool(DrawingTool.text);
      
      expect(container.read(drawingControllerProvider).canvas?.elements.length, 1);
      
      controller.finalizeText();
      
      expect(container.read(drawingControllerProvider).canvas?.elements.length, 0);
      expect(container.read(drawingControllerProvider).isToolPanelExpanded, isFalse);
    });

    test('styling methods update state transiently if editing', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing('art-123');
      controller.setTool(DrawingTool.text);
      final id = container.read(drawingControllerProvider).editingTextId!;
      
      final initialStackLength = container.read(drawingControllerProvider).undoStack.length;
      
      controller.setTextFontFamily('Baloo2');
      expect(container.read(drawingControllerProvider).undoStack.length, initialStackLength);

      final text = container.read(drawingControllerProvider).canvas!.elements.first as TextElement;
      expect(text.fontFamily, 'Baloo2');
    });

    test('styling methods commit immediately if NOT editing', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing('art-123');
      controller.setTool(DrawingTool.text);
      controller.updateText(container.read(drawingControllerProvider).editingTextId!, 'Sample');
      controller.finalizeText();
      
      // Select it again but don't tap Edit
      final id = container.read(drawingControllerProvider).canvas!.elements.first.id;
      controller.selectElement(id);
      
      final initialStackLength = container.read(drawingControllerProvider).undoStack.length;
      
      controller.setTextFontSize(64.0);
      
      expect(container.read(drawingControllerProvider).undoStack.length, initialStackLength + 1);
      final text = container.read(drawingControllerProvider).canvas!.elements.first as TextElement;
      expect(text.size, 64.0);
    });

    test('tapping another element finalizes current text editing', () {
      final controller = container.read(drawingControllerProvider.notifier);
      controller.createNewDrawing('art-123');
      
      // Add a sticker first
      controller.addSticker(const Offset(0, 0));
      final stickerId = container.read(drawingControllerProvider).canvas!.elements.first.id;
      
      // Start text
      controller.setTool(DrawingTool.text);
      controller.updateText(container.read(drawingControllerProvider).editingTextId!, 'Text Content');
      
      // Select sticker
      controller.selectElement(stickerId);
      
      final state = container.read(drawingControllerProvider);
      expect(state.editingTextId, isNull);
      expect(state.isToolPanelExpanded, isFalse);
      
      final text = state.canvas!.elements.whereType<TextElement>().first;
      expect(text.text, 'Text Content');
    });
  });
}
