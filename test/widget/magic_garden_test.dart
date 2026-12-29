import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:little_explorer/games/magic_garden/magic_garden_screen.dart';

void main() {
  testWidgets('garden tap changes the visible state', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: MagicGardenScreen()));
    await tester.tap(find.text('Chạm để tưới cây'));
    await tester.pump();
    expect(find.text('Cây đã nở hoa!'), findsOneWidget);
  });
}
