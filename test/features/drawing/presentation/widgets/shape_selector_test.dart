import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:kids_draw_pro/app/providers/repository_providers.dart';
import 'package:kids_draw_pro/features/drawing/domain/entities/canvas_drawing.dart';
import 'package:kids_draw_pro/features/drawing/domain/repositories/drawing_repository.dart';
import 'package:kids_draw_pro/features/drawing/presentation/widgets/drawing_toolbar.dart';
import 'package:kids_draw_pro/features/drawing/application/state/drawing_state.dart';
import 'package:kids_draw_pro/features/drawing/presentation/controllers/drawing_controller.dart';
import '../../../../support/support.dart';

class MockDrawingRepository extends Mock implements DrawingRepository {}

void main() {
  late MockDrawingRepository mockRepository;

  setUp(() {
    mockRepository = MockDrawingRepository();
    when(() => mockRepository.getPreference(any())).thenAnswer((_) async => null);
    when(() => mockRepository.putPreference(any(), any())).thenAnswer((_) async {});
    registerFallbackValue(CanvasDrawing(
      artworkId: '',
      updatedAt: DateTime.now(),
    ));
  });

  Widget createTestWidget() {
    return ProviderScope(
      overrides: [
        RepositoryProviders.drawingRepository.overrideWithValue(mockRepository),
      ],
      child: const MaterialApp(
        home: Scaffold(
          body: Align(
            alignment: Alignment.bottomCenter,
            child: DrawingToolbar(),
          ),
        ),
      ),
    );
  }

  group('ShapeSelector Widget Tests', () {
    testWidgets('shows icons and title case labels in shape chips', (tester) async {
      tester.view.physicalSize = const Size(1200, 1200); // Plenty of space
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      when(() => mockRepository.loadDraft(any())).thenAnswer((_) async => CanvasDrawing(
        artworkId: DrawingRepository.globalDraftId,
        updatedAt: DateTime.now(),
      ));

      await tester.pumpWidget(createTestWidget());
      
      // Select Shapes tool
      final container = ProviderScope.containerOf(tester.element(find.byType(DrawingToolbar)));
      container.read(drawingControllerProvider.notifier).setTool(DrawingTool.shapes);
      await tester.pumpAndSettle();

      // Check for some expected labels
      expect(find.text('Rectangle'), findsOneWidget);
      expect(find.text('Circle'), findsOneWidget);
      expect(find.text('Star'), findsOneWidget);
      
      // Check for an icon (using text search as they are character-based)
      expect(find.text('□'), findsOneWidget); // Rectangle icon
      expect(find.text('○'), findsOneWidget); // Circle icon
      expect(find.text('★'), findsOneWidget); // Star icon
    });
  });
}
