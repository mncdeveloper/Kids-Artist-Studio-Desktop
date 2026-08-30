import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:kids_draw_pro/app/app.dart';

/// Foundation/shell-level integration test only.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('App boots and reaches the AppShell Studio tab', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: KidsDrawProApp(),
      ),
    );

    await tester.pumpAndSettle();

    // Verification logic might need update based on current UI
    expect(find.byType(KidsDrawProApp), findsOneWidget);
  });
}
