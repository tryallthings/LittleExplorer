import 'package:flutter_test/flutter_test.dart';
import 'package:little_explorer/core/content/game_definitions.dart';
import 'package:little_explorer/games/animal_discovery/animal_discovery_controller.dart';

void main() {
  test('animal discovery only selects configured animals', () {
    final c = AnimalDiscoveryController(const AnimalDiscoveryConfig(['cat']));
    c.tap('dog');
    expect(c.selectedId, isNull);
    c.tap('cat');
    expect(c.selectedId, 'cat');
  });
}
