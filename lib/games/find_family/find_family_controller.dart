import '../../core/content/game_definitions.dart';

class FindFamilyController {
  FindFamilyController(this.config);
  final FamilyConfig config;
  int roundIndex = 0;
  String? selectedId;
  FamilyRound get round => config.rounds[roundIndex % config.rounds.length];
  bool choose(String id) {
    selectedId = id;
    return id == round.correctParentId;
  }

  void retry() => selectedId = null;
}
