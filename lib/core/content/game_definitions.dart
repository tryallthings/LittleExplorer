enum InteractionType { tap, choice }

class GameDefinition {
  const GameDefinition({
    required this.id,
    required this.titleVi,
    required this.interactionType,
    required this.repeatable,
    required this.config,
    this.instructionAsset,
  });
  final String id;
  final String titleVi;
  final String? instructionAsset;
  final InteractionType interactionType;
  final bool repeatable;
  final Object config;

  Map<String, dynamic> toJson() => {
    'id': id,
    'titleVi': titleVi,
    if (instructionAsset != null) 'instructionAsset': instructionAsset,
    'interactionType': interactionType.name,
    'repeatable': repeatable,
    'config': switch (config) {
      AnimalDiscoveryConfig c => {'animalIds': c.animalIds},
      MatchConfig c => {
        'choiceCount': c.choiceCount,
        'rounds': [
          for (final r in c.rounds)
            {'pairId': r.pairId, 'choiceIds': r.choiceIds},
        ],
      },
      FeedConfig c => {
        'rounds': [
          for (final r in c.rounds)
            {
              'animalId': r.animalId,
              'correctFoodId': r.correctFoodId,
              'choiceFoodIds': r.choiceFoodIds,
            },
        ],
      },
      FamilyConfig c => {
        'rounds': [
          for (final r in c.rounds)
            {
              'childId': r.childId,
              'correctParentId': r.correctParentId,
              'parentIds': r.parentIds,
            },
        ],
      },
      GardenConfig c => {'transformIds': c.transformIds},
      _ => <String, dynamic>{},
    },
  };
}

class AnimalDiscoveryConfig {
  const AnimalDiscoveryConfig(this.animalIds);
  final List<String> animalIds;
}

class MatchRound {
  const MatchRound({required this.pairId, required this.choiceIds});
  final String pairId;
  final List<String> choiceIds;
}

class MatchConfig {
  const MatchConfig({required this.choiceCount, required this.rounds});
  final int choiceCount;
  final List<MatchRound> rounds;
}

class FeedRound {
  const FeedRound({
    required this.animalId,
    required this.correctFoodId,
    required this.choiceFoodIds,
  });
  final String animalId;
  final String correctFoodId;
  final List<String> choiceFoodIds;
}

class FeedConfig {
  const FeedConfig(this.rounds);
  final List<FeedRound> rounds;
}

class FamilyRound {
  const FamilyRound({
    required this.childId,
    required this.correctParentId,
    required this.parentIds,
  });
  final String childId;
  final String correctParentId;
  final List<String> parentIds;
}

class FamilyConfig {
  const FamilyConfig(this.rounds);
  final List<FamilyRound> rounds;
}

class GardenConfig {
  const GardenConfig(this.transformIds);
  final List<String> transformIds;
}
