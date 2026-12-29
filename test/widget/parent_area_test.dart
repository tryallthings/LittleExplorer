import 'package:flutter_test/flutter_test.dart';
import 'package:little_explorer/app/app.dart';

void main() {
  testWidgets('parent controls are behind an intentional gate', (tester) async {
    await tester.pumpWidget(const LittleExplorerApp());
    await tester.tap(find.byTooltip('Khu vực người chăm sóc'));
    await tester.pumpAndSettle();
    expect(find.text('Nhấn và giữ trong 3 giây.'), findsOneWidget);
  });
}
