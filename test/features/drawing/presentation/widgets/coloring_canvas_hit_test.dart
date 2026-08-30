import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kids_draw_pro/features/drawing/domain/entities/coloring_page.dart';
import 'package:kids_draw_pro/features/drawing/domain/entities/coloring_page_library.dart';
import 'package:kids_draw_pro/features/drawing/presentation/widgets/coloring_canvas.dart';

void main() {
  group('Coloring Canvas Hit Testing (Feature-07D-3)', () {
    testWidgets('tapping inside a region should trigger onRegionTapped with correct ID', (tester) async {
      // Set larger surface for 1000x1000 canvas
      tester.view.physicalSize = const Size(1200, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      String? tappedRegionId;
      const testPage = ColoringPageDefinition(
        id: 'test_vector',
        displayName: 'Test Vector',
        category: ColoringCategory.animals,
        thumbnailId: 't',
        regions: [
          ColoringRegion(
            id: 'head',
            commands: [
              GeometryCommand(type: GeometryCommandType.moveTo, points: [0.4, 0.4]),
              GeometryCommand(type: GeometryCommandType.lineTo, points: [0.6, 0.4]),
              GeometryCommand(type: GeometryCommandType.lineTo, points: [0.6, 0.6]),
              GeometryCommand(type: GeometryCommandType.lineTo, points: [0.4, 0.6]),
              GeometryCommand(type: GeometryCommandType.close),
            ],
          ),
        ],
      );

      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 1000,
              height: 1000,
              child: ColoringCanvas(
                definition: testPage,
                onRegionTapped: (id) => tappedRegionId = id,
              ),
            ),
          ),
        ),
      ));
      
      final canvasFinder = find.byType(ColoringCanvas);
      final center = tester.getCenter(canvasFinder);

      // Artwork center (0.5, 0.5) is inside the 'head' rectangle [0.4, 0.6]
      await tester.tapAt(center + const Offset(0, 20)); 
      await tester.pump();
      expect(tappedRegionId, 'head');
    });

    testWidgets('tapping outside all regions should not trigger callback', (tester) async {
      String? tappedRegionId;
      const testPage = ColoringPageDefinition(
        id: 'test_vector',
        displayName: 'Test Vector',
        category: ColoringCategory.animals,
        thumbnailId: 't',
        regions: [],
      );

      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 500,
            height: 500,
            child: ColoringCanvas(
              definition: testPage,
              onRegionTapped: (id) => tappedRegionId = id,
            ),
          ),
        ),
      ));

      // Tap near corner (0.05, 0.05) - empty space
      await tester.tapAt(const Offset(25, 25));
      await tester.pump();
      
      expect(tappedRegionId, isNull);
    });
  });
}
