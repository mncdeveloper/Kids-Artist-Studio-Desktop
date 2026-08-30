import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';

import 'package:kids_draw_pro/app/providers/repository_providers.dart';
import 'package:kids_draw_pro/features/drawing/domain/entities/canvas_drawing.dart';
import 'package:kids_draw_pro/features/drawing/domain/repositories/drawing_repository.dart';
import 'package:kids_draw_pro/features/drawing/presentation/widgets/drawing_toolbar.dart';
import 'package:kids_draw_pro/features/drawing/presentation/controllers/drawing_controller.dart';
import 'package:kids_draw_pro/features/drawing/domain/entities/palette_color.dart';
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

  group('Professional 2-Row Color Palette (Feature-05.3)', () {
    testWidgets('renders all colors in two rows', (tester) async {
      tester.view.physicalSize = const Size(1200, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      // Expand panel
      await tester.tap(find.text('Brush Options'));
      await tester.pumpAndSettle();

      // Verify some representative colors
      expect(find.byTooltip('Black'), findsOneWidget);
      expect(find.byTooltip('Red'), findsOneWidget);
      expect(find.byKey(const Key('color_custom')), findsOneWidget);
    });

    testWidgets('selecting a color updates controller state', (tester) async {
      tester.view.physicalSize = const Size(1200, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      // Expand panel
      await tester.tap(find.text('Brush Options'));
      await tester.pumpAndSettle();

      // Select Red
      await tester.tap(find.byTooltip('Red'));
      await tester.pump();

      final container = ProviderScope.containerOf(tester.element(find.byType(DrawingToolbar)));
      final state = container.read(drawingControllerProvider);
      expect(state.selectedColor, 0xFFF44336);
    });

    testWidgets('long press shows color name tooltip', (tester) async {
      tester.view.physicalSize = const Size(1200, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      // Expand panel
      await tester.tap(find.text('Brush Options'));
      await tester.pumpAndSettle();

      final redFinder = find.byTooltip('Red');

      // Tooltip appears on long press
      await tester.longPress(redFinder);
      await tester.pump(const Duration(seconds: 1));
      
      expect(find.text('Red'), findsWidgets);
    });

    testWidgets('custom color slot opens picker and updates state', (tester) async {
      tester.view.physicalSize = const Size(1200, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      // Expand panel
      await tester.tap(find.text('Brush Options'));
      await tester.pumpAndSettle();

      final customFinder = find.byKey(const Key('color_custom'));
      expect(customFinder, findsOneWidget);

      await tester.tap(customFinder);
      await tester.pumpAndSettle();

      // Verify Color Picker Dialog is open
      expect(find.text('Custom Color'), findsOneWidget);
      expect(find.byType(ColorPicker), findsOneWidget);

      // Select a color in the picker (simulated by finding the Apply button)
      // and checking if the controller updates.
      // In a real widget test, we'd interact with the picker's internal widgets.
      
      await tester.tap(find.text('Apply'));
      await tester.pumpAndSettle();

      final container = ProviderScope.containerOf(tester.element(find.byType(DrawingToolbar)));
      final state = container.read(drawingControllerProvider);
      
      // Default blue grey is 0xFF607D8B
      expect(state.selectedColor, 0xFF607D8B);
    });
  });
}
