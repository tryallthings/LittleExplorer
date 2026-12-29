import 'game_definitions.dart';
import 'models.dart';

class ContentValidationException implements Exception {
  const ContentValidationException(this.errors);
  final List<String> errors;
  @override String toString() => errors.join('; ');
}

class ContentManifest {
  const ContentManifest({required this.entries, required this.relationships, required this.games, this.developmentPlaceholders = false});
  final List<ContentEntry> entries;
  final List<Relationship> relationships;
  final List<GameDefinition> games;
  final bool developmentPlaceholders;
}

class ContentValidator {
  static void validate(ContentManifest manifest, {bool release = false}) {
    final errors = <String>[];
    final ids = <String>{};
    for (final entry in manifest.entries) { if (!ids.add(entry.id)) errors.add('duplicate content id: ${entry.id}'); }
    final relationships = <String>{};
    for (final relationship in manifest.relationships) { if (!relationships.add(relationship.id)) errors.add('duplicate relationship id: ${relationship.id}'); }
    final byId = {for (final entry in manifest.entries) entry.id: entry};
    String? entry(String id) => byId.containsKey(id) ? null : 'missing content id: $id';
    for (final relationship in manifest.relationships) {
      if (relationship is MatchPair) { for (final id in [relationship.leftId, relationship.rightId]) { final error = entry(id); if (error != null) errors.add(error); } }
      if (relationship is FoodFor) { for (final id in [relationship.animalId, relationship.foodId]) { final error = entry(id); if (error != null) errors.add(error); } }
      if (relationship is ParentOf) { for (final id in [relationship.parentId, relationship.childId]) { final error = entry(id); if (error != null) errors.add(error); } }
      if (relationship is GardenTransform) { for (final id in [relationship.sourceId, relationship.resultId]) { final error = entry(id); if (error != null) errors.add(error); } if (relationship.action != 'water') errors.add('unsupported garden action: ${relationship.action}'); }
    }
    for (final game in manifest.games) {
      if (game.config is FamilyConfig) for (final round in (game.config as FamilyConfig).rounds) { if (round.parentIds.length < 2 || round.parentIds.length > 3) errors.add('family round must have 2-3 candidates'); if (!round.parentIds.contains(round.correctParentId)) errors.add('family answer not in candidates'); }
      if (game.config is MatchConfig) for (final round in (game.config as MatchConfig).rounds) { if (round.choiceIds.toSet().length != round.choiceIds.length) errors.add('duplicate match choice'); if (!round.choiceIds.contains(round.pairId)) errors.add('missing match pair choice'); }
      if (game.config is FeedConfig) for (final round in (game.config as FeedConfig).rounds) { if (round.choiceFoodIds.length < 2) errors.add('feed round needs at least two choices'); if (!round.choiceFoodIds.contains(round.correctFoodId)) errors.add('missing feed answer'); }
    }
    if (release && manifest.developmentPlaceholders) errors.add('development placeholders are not allowed in release mode');
    if (errors.isNotEmpty) throw ContentValidationException(errors);
  }
}
