import 'package:flutter_test/flutter_test.dart';
import 'package:little_explorer/core/content/game_definitions.dart';
import 'package:little_explorer/games/find_family/find_family_controller.dart';

void main() {
  test('family accepts only the configured parent', () {
    final c = FindFamilyController(
      const FamilyConfig([
        FamilyRound(
          childId: 'rabbit',
          correctParentId: 'dog',
          parentIds: ['dog', 'cow'],
        ),
      ]),
    );
    expect(c.choose('cow'), isFalse);
    expect(c.choose('dog'), isTrue);
  });
}
