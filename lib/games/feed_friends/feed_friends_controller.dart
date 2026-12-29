import '../../core/content/game_definitions.dart';

class FeedFriendsController {
  FeedFriendsController(this.config);
  final FeedConfig config;
  int roundIndex = 0;
  String? selectedId;
  FeedRound get round => config.rounds[roundIndex % config.rounds.length];
  bool choose(String id) {
    selectedId = id;
    return id == round.correctFoodId;
  }

  void retry() => selectedId = null;
}
