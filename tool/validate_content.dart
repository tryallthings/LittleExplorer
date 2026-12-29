import 'dart:convert';
import 'dart:io';

import 'package:little_explorer/core/content/content_validator.dart';
import 'package:little_explorer/core/content/game_definitions.dart';
import 'package:little_explorer/core/content/models.dart';

ContentManifest readManifest() {
  final json = jsonDecode(
    File('assets/game_data/content_manifest.json').readAsStringSync(),
  ) as Map<String, dynamic>;
  final entries = [
    for (final item in json['entries'] as List)
      ContentEntry.fromJson(Map<String, dynamic>.from(item as Map)),
  ];
  final relationships = <Relationship>[];
  for (final raw in (json['relationships'] as List? ?? const [])) {
    final item = Map<String, dynamic>.from(raw as Map);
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
      default:
        throw FormatException('unknown relationship type: ${item['type']}');
    }
  }
  final games = <GameDefinition>[];
  for (final raw in (json['games'] as List? ?? const [])) {
    final item = Map<String, dynamic>.from(raw as Map);
    final config = Map<String, dynamic>.from(item['config'] as Map);
    final id = item['id'] as String;
    final Object parsed = switch (id) {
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
      'magic_garden' => GardenConfig(List<String>.from(config['transformIds'])),
      _ => throw FormatException('unknown game id: $id'),
    };
    games.add(
      GameDefinition(
        id: id,
        titleVi: item['titleVi'],
        interactionType: InteractionType.values.byName(item['interactionType']),
        repeatable: item['repeatable'],
        config: parsed,
      ),
    );
  }
  return ContentManifest(
    entries: entries,
    relationships: relationships,
    games: games,
    developmentPlaceholders: json['developmentPlaceholders'] == true,
  );
}

void main(List<String> args) {
  final mode = args.contains('--mode=release') ? 'release' : 'development';
  try {
    ContentValidator.validate(readManifest(), release: mode == 'release');
    stdout.writeln('Content validation passed ($mode).');
  } on Object catch (error) {
    stderr.writeln('Content validation failed ($mode): $error');
    exitCode = 1;
  }
}
