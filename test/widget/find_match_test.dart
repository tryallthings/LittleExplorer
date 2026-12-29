import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:little_explorer/games/find_match/find_match_screen.dart';

void main() {
  testWidgets('match offers accessible choices', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: FindMatchScreen()));
    expect(find.text('Mèo'), findsOneWidget);
  });
}
