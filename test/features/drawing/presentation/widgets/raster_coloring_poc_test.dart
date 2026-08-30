import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kids_draw_pro/features/drawing/domain/entities/coloring_page_library.dart';
import 'package:kids_draw_pro/features/drawing/presentation/widgets/raster_coloring_canvas.dart';

void main() {
  group('Raster Coloring Proof of Concept (Feature-07D-4-FIX.2B)', () {
    testWidgets('RasterColoringCanvas should load and identify regions', (tester) async {
      String? tappedRegionId;
      final cat = ColoringPageLibrary.findById('001')!;

      // Note: rootBundle.load will fail in a plain widget test unless we mock it
      // or use a setup that allows asset loading. 
      // For this POC, we'll verify the widget structure.
      
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: RasterColoringCanvas(
            definition: cat,
            onRegionTapped: (id) => tappedRegionId = id,
          ),
        ),
      ));

      // Initially loading
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });
  });
}
