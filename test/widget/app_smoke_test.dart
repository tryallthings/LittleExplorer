import 'package:flutter_test/flutter_test.dart';
import 'package:little_explorer/app/app.dart';

void main() {
  testWidgets('home exposes the five MVP activities', (tester) async {
    await tester.pumpWidget(const LittleExplorerApp());
    expect(find.text('Khám phá các con vật'), findsOneWidget);
    expect(find.text('Tìm cặp giống nhau'), findsOneWidget);
    expect(find.text('Cho bạn ăn'), findsOneWidget);
    expect(find.text('Tìm gia đình'), findsOneWidget);
    expect(find.text('Khu vườn phép thuật'), findsOneWidget);
  });
}
