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

  group('DrawingToolbar Responsive Verification (Feature-05 Revision)', () {
    testWidgets('no overflow on 320dp width with Shapes tool active', (tester) async {
      // Smallest target width
      tester.view.physicalSize = const Size(320, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      when(() => mockRepository.loadDraft(any())).thenAnswer((_) async => CanvasDrawing(
        artworkId: DrawingRepository.globalDraftId,
        updatedAt: DateTime.now(),
      ));

      await tester.pumpWidget(createTestWidget());
      
      // Select Shapes tool to show the most crowded context panel
      final container = ProviderScope.containerOf(tester.element(find.byType(DrawingToolbar)));
      container.read(drawingControllerProvider.notifier).setTool(DrawingTool.shapes);
      
      await tester.pumpAndSettle();

      // Verify no RenderFlex overflows
      expect(tester.takeException(), isNull);
      
      // Verify main tools are visible
      expect(find.text('Brush'), findsOneWidget);
      expect(find.text('Save'), findsOneWidget);
      expect(find.text('Delete'), findsOneWidget);
    });

    testWidgets('shape selector labels are Title Case and icons are present', (tester) async {
      tester.view.physicalSize = const Size(1200, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(createTestWidget());
      
      final container = ProviderScope.containerOf(tester.element(find.byType(DrawingToolbar)));
      container.read(drawingControllerProvider.notifier).setTool(DrawingTool.shapes);
      await tester.pumpAndSettle();

      // Check for Title Case (e.g. 'Rectangle' not 'RECTANGLE')
      expect(find.text('Rectangle'), findsOneWidget);
      expect(find.text('Circle'), findsOneWidget);
      
      // Check for icons
      expect(find.text('□'), findsOneWidget);
      expect(find.text('○'), findsOneWidget);
    });
  });
}
