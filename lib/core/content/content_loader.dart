import 'dart:convert';

import 'package:flutter/services.dart';

import 'game_definitions.dart';
import 'models.dart';
import 'content_validator.dart';

class ContentLoader {
  Future<ContentManifest> load({bool release = false}) async {
    final raw = await rootBundle.loadString(
      'assets/game_data/content_manifest.json',
    );
    final json = jsonDecode(raw) as Map<String, dynamic>;
    final entries = [
      for (final value in (json['entries'] as List))
        ContentEntry.fromJson(Map<String, dynamic>.from(value as Map)),
    ];
    final relationships = <Relationship>[];
    for (final value in (json['relationships'] as List? ?? const [])) {
      final item = Map<String, dynamic>.from(value as Map);
      switch (item['type']) {
        case 'match_pair':
          relationships.add(
            MatchPair(
              id: item['id'],
              leftId: item['leftId'],
              rightId: item['rightId'],
            ),
          );
        case 'food_for':
          relationships.add(
            FoodFor(
              id: item['id'],
              animalId: item['animalId'],
              foodId: item['foodId'],
            ),
          );
        case 'parent_of':
          relationships.add(
            ParentOf(
              id: item['id'],
              parentId: item['parentId'],
              childId: item['childId'],
            ),
          );
        case 'garden_transform':
          relationships.add(
            GardenTransform(
              id: item['id'],
              sourceId: item['sourceId'],
              resultId: item['resultId'],
              action: item['action'],
            ),
          );
      }
    }
    final games = <GameDefinition>[];
    for (final value in (json['games'] as List? ?? const [])) {
      final item = Map<String, dynamic>.from(value as Map);
      final config = Map<String, dynamic>.from(item['config'] as Map);
      final type = item['id'] as String;
      Object parsed = switch (type) {
        'animal_discovery' => AnimalDiscoveryConfig(
          List<String>.from(config['animalIds']),
        ),
        'find_match' => MatchConfig(
          choiceCount: config['choiceCount'],
          rounds: [
            for (final r in config['rounds'])
              MatchRound(
                pairId: r['pairId'],
                choiceIds: List<String>.from(r['choiceIds']),
              ),
          ],
        ),
        'feed_friends' => FeedConfig([
          for (final r in config['rounds'])
            FeedRound(
              animalId: r['animalId'],
              correctFoodId: r['correctFoodId'],
              choiceFoodIds: List<String>.from(r['choiceFoodIds']),
            ),
        ]),
        'find_family' => FamilyConfig([
          for (final r in config['rounds'])
            FamilyRound(
              childId: r['childId'],
              correctParentId: r['correctParentId'],
              parentIds: List<String>.from(r['parentIds']),
            ),
        ]),
        _ => GardenConfig(
          List<String>.from(config['transformIds'] ?? const []),
        ),
      };
      games.add(
        GameDefinition(
          id: type,
          titleVi: item['titleVi'],
          interactionType: InteractionType.values.byName(
            item['interactionType'],
          ),
          repeatable: item['repeatable'],
          config: parsed,
        ),
      );
    }
    final manifest = ContentManifest(
      entries: entries,
      relationships: relationships,
      games: games,
      developmentPlaceholders: json['developmentPlaceholders'] == true,
    );
    ContentValidator.validate(manifest, release: release);
    return manifest;
  }
}
