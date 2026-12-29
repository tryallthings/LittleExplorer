import 'package:flutter_test/flutter_test.dart';
import 'package:little_explorer/core/content/game_definitions.dart';
import 'package:little_explorer/games/magic_garden/magic_garden_controller.dart';

void main() {
  test('garden transform is repeatable', () {
    final c = MagicGardenController(const GardenConfig(['water_sprout']));
    c.tap();
    c.tap();
    expect(c.transformed, isTrue);
  });
}
