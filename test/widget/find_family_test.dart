import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:little_explorer/games/find_family/find_family_screen.dart';

void main() {
  testWidgets('family has candidate choices', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: FindFamilyScreen()));
    expect(find.text('Mèo lớn'), findsOneWidget);
  });
}
