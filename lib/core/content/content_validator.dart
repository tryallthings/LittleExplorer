import 'game_definitions.dart';
import 'models.dart';

class ContentValidationException implements Exception {
  const ContentValidationException(this.errors);
  final List<String> errors;
  @override
  String toString() => errors.join('; ');
}

class ContentManifest {
  const ContentManifest({
    required this.entries,
    required this.relationships,
    required this.games,
    this.developmentPlaceholders = false,
  });
  final List<ContentEntry> entries;
  final List<Relationship> relationships;
  final List<GameDefinition> games;
  final bool developmentPlaceholders;
}

class ContentValidator {
  static void validate(ContentManifest manifest, {bool release = false}) {
    final errors = <String>[];
    final ids = <String>{};
    for (final entry in manifest.entries) {
      if (!ids.add(entry.id)) errors.add('duplicate content id: ${entry.id}');
    }
    final relationships = <String>{};
    for (final relationship in manifest.relationships) {
      if (!relationships.add(relationship.id))
        errors.add('duplicate relationship id: ${relationship.id}');
    }
    final byId = {for (final entry in manifest.entries) entry.id: entry};
    final relationshipsById = {
      for (final relationship in manifest.relationships)
        relationship.id: relationship,
    };
    for (final item in manifest.entries) {
      if (item.id.trim().isEmpty) errors.add('content id must not be empty');
      if (item.displayNameVi.trim().isEmpty)
        errors.add('displayNameVi must not be empty: ${item.id}');
      for (final asset in [
        item.imageAsset,
        item.narrationAsset,
        item.soundAsset,
      ]) {
        if (asset != null &&
            (!asset.startsWith('assets/') ||
                asset.contains('..') ||
                asset.contains('://'))) {
          errors.add('invalid asset reference: $asset');
        }
      }
      if (item.kind == ContentKind.animal && item.soundAsset == null)
        errors.add('animal missing sound asset: ${item.id}');
    }
    String? entry(String id) =>
        byId.containsKey(id) ? null : 'missing content id: $id';
    for (final relationship in manifest.relationships) {
      if (relationship is MatchPair) {
        for (final id in [relationship.leftId, relationship.rightId]) {
          final error = entry(id);
          if (error != null) errors.add(error);
        }
        if (relationship.leftId == relationship.rightId)
          errors.add('match pair endpoints must differ: ${relationship.id}');
      }
      if (relationship is FoodFor) {
        for (final id in [relationship.animalId, relationship.foodId]) {
          final error = entry(id);
          if (error != null) errors.add(error);
        }
        if (byId[relationship.animalId]?.kind != ContentKind.animal ||
            byId[relationship.foodId]?.kind != ContentKind.food)
          errors.add(
            'food_for endpoints have invalid kinds: ${relationship.id}',
          );
      }
      if (relationship is ParentOf) {
        for (final id in [relationship.parentId, relationship.childId]) {
          final error = entry(id);
          if (error != null) errors.add(error);
        }
        if (byId[relationship.parentId]?.kind != ContentKind.animal ||
            byId[relationship.childId]?.kind != ContentKind.animal)
          errors.add(
            'parent_of endpoints have invalid kinds: ${relationship.id}',
          );
      }
      if (relationship is GardenTransform) {
        for (final id in [relationship.sourceId, relationship.resultId]) {
          final error = entry(id);
          if (error != null) errors.add(error);
        }
        if (byId[relationship.sourceId]?.kind != ContentKind.plant ||
            byId[relationship.resultId]?.kind != ContentKind.plant)
          errors.add(
            'garden_transform endpoints have invalid kinds: ${relationship.id}',
          );
        if (relationship.action != 'water')
          errors.add('unsupported garden action: ${relationship.action}');
      }
    }
    for (final game in manifest.games) {
      if (game.interactionType == InteractionType.tap &&
          game.config is! AnimalDiscoveryConfig &&
          game.config is! GardenConfig)
        errors.add('invalid tap game mapping: ${game.id}');
      if (game.interactionType == InteractionType.choice &&
          game.config is! MatchConfig &&
          game.config is! FeedConfig &&
          game.config is! FamilyConfig)
        errors.add('invalid choice game mapping: ${game.id}');
      if (game.config is AnimalDiscoveryConfig &&
          (game.config as AnimalDiscoveryConfig).animalIds.isEmpty)
        errors.add('animal discovery needs animals');
      if (game.config is FamilyConfig)
        for (final round in (game.config as FamilyConfig).rounds) {
          if (round.parentIds.length < 2 || round.parentIds.length > 3)
            errors.add('family round must have 2-3 candidates');
          if (round.parentIds.toSet().length != round.parentIds.length)
            errors.add('duplicate family candidate');
          if (!round.parentIds.contains(round.correctParentId))
            errors.add('family answer not in candidates');
        }
      if (game.config is MatchConfig)
        for (final round in (game.config as MatchConfig).rounds) {
          final config = game.config as MatchConfig;
          if (config.choiceCount < 2 || config.choiceCount > 4)
            errors.add('unsupported match choice count');
          if (round.choiceIds.length != config.choiceCount)
            errors.add('match choice count mismatch');
          if (round.choiceIds.toSet().length != round.choiceIds.length)
            errors.add('duplicate match choice');
          final pair = relationshipsById[round.pairId];
          if (pair is! MatchPair) {
            errors.add('missing match pair: ${round.pairId}');
          } else {
            if (!round.choiceIds.contains(pair.rightId))
              errors.add('missing match pair choice');
            final leftKey = byId[pair.leftId]?.matchKey;
            final rightKey = byId[pair.rightId]?.matchKey;
            final validChoices = round.choiceIds
                .where(
                  (id) => byId[id]?.matchKey == leftKey && id != pair.leftId,
                )
                .length;
            if (validChoices != 1 ||
                leftKey == null ||
                rightKey == null ||
                leftKey != rightKey)
              errors.add('match round must have exactly one valid answer');
          }
        }
      if (game.config is FeedConfig)
        for (final round in (game.config as FeedConfig).rounds) {
          if (round.choiceFoodIds.length < 2)
            errors.add('feed round needs at least two choices');
          if (round.choiceFoodIds.toSet().length != round.choiceFoodIds.length)
            errors.add('duplicate feed choice');
          if (!round.choiceFoodIds.contains(round.correctFoodId))
            errors.add('missing feed answer');
        }
    }
    if (release && manifest.developmentPlaceholders)
      errors.add('development placeholders are not allowed in release mode');
    if (errors.isNotEmpty) throw ContentValidationException(errors);
  }
}
