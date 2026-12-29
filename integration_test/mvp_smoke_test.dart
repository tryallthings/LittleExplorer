import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:integration_test/integration_test.dart';
import 'package:little_explorer/app/app.dart';
import 'package:little_explorer/features/home/activity_entry.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('offline portrait MVP exposes all five activities', (
    tester,
  ) async {
    await tester.pumpWidget(const LittleExplorerApp());
    expect(find.byType(ActivityEntry), findsNWidgets(5));
    for (var i = 0; i < 5; i++) {
      await tester.tap(find.byType(ActivityEntry).at(i));
      await tester.pumpAndSettle();
      expect(find.byType(BackButton), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
    }
  });
}
