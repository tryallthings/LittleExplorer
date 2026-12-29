import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:little_explorer/games/animal_discovery/animal_discovery_screen.dart';

void main() {
  testWidgets('animal discovery exposes accessible choices', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: AnimalDiscoveryScreen()));
    expect(find.byType(FilledButton), findsNWidgets(5));
  });
}
