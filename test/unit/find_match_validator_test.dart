import 'package:flutter_test/flutter_test.dart';
import 'package:little_explorer/core/content/game_definitions.dart';
import 'package:little_explorer/games/find_match/find_match_controller.dart';

void main() {
  test('match evaluates only configured pair answer', () {
    final c = FindMatchController(
      const MatchConfig(
        choiceCount: 2,
        rounds: [
          MatchRound(pairId: 'dog', choiceIds: ['dog', 'duck']),
        ],
      ),
    );
    expect(c.choose('duck'), isFalse);
    expect(c.choose('dog'), isTrue);
  });
}
