import 'package:flutter_test/flutter_test.dart';
import 'package:little_explorer/core/content/game_definitions.dart';
import 'package:little_explorer/games/feed_friends/feed_friends_controller.dart';

void main() {
  test('feed evaluates the round answer', () {
    final c = FeedFriendsController(
      const FeedConfig([
        FeedRound(
          animalId: 'rabbit',
          correctFoodId: 'carrot',
          choiceFoodIds: ['carrot', 'leaf'],
        ),
      ]),
    );
    expect(c.choose('leaf'), isFalse);
    expect(c.choose('carrot'), isTrue);
  });
}
