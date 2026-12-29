import '../../core/content/game_definitions.dart';

class FindMatchController {
  FindMatchController(this.config);
  final MatchConfig config;
  int roundIndex = 0;
  String? selectedId;
  MatchRound get round => config.rounds[roundIndex % config.rounds.length];
  bool choose(String id) {
    selectedId = id;
    return id == round.pairId;
  }

  void retry() => selectedId = null;
}
