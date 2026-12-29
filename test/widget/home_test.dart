import 'package:flutter_test/flutter_test.dart';
import 'package:little_explorer/app/app.dart';
import 'package:little_explorer/features/home/activity_entry.dart';

void main() {
  testWidgets('home has five labeled entry points', (tester) async {
    await tester.pumpWidget(const LittleExplorerApp());
    expect(find.byType(ActivityEntry), findsNWidgets(5));
  });
}
