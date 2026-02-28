import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:orchestration_dashboard/app.dart';

void main() {
  testWidgets('App renders dashboard title', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: OrchestratorApp()),
    );

    expect(find.text('ORCHESTRATION DASHBOARD'), findsOneWidget);
  });
}
