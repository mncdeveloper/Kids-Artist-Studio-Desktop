import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kids_draw_pro/kds/components/dialogs/aurora_dialog.dart';

void main() {
  group('AuroraDialog Overflow Fix', () {
    testWidgets('3-action dialog renders vertically on small screen without overflow', (tester) async {
      // Set a very narrow screen width (e.g., 320dp like an old iPhone or small Android)
      tester.view.physicalSize = const Size(320, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => Center(
                child: ElevatedButton(
                  onPressed: () => AuroraDialog.show(
                    context,
                    title: 'Save Changes?',
                    message: 'Do you want to update the original drawing or create a new copy?',
                    confirmLabel: 'Update Drawing',
                    neutralLabel: 'Create Copy',
                    cancelLabel: 'Cancel',
                  ),
                  child: const Text('Show'),
                ),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Show'));
      await tester.pumpAndSettle();

      // Verify all buttons are present
      expect(find.text('Update Drawing'), findsOneWidget);
      expect(find.text('Create Copy'), findsOneWidget);
      expect(find.text('Cancel'), findsOneWidget);

      final confirmBox = tester.getRect(find.text('Update Drawing'));
      final neutralBox = tester.getRect(find.text('Create Copy'));
      
      debugPrint('Confirm Box: $confirmBox');
      debugPrint('Neutral Box: $neutralBox');

      // Vertical check: confirm should be above neutral
      expect(confirmBox.top < neutralBox.top, isTrue);
      
      // Width check: buttons should be relatively wide (full width of dialog)
      expect(confirmBox.width > 140, isTrue); 
    });
  });
}
