enum ContentKind { animal, food, plant, mascot, object }

enum RelationshipType { matchPair, foodFor, parentOf, gardenTransform }

class ContentEntry {
  const ContentEntry({
    required this.id,
    required this.kind,
    required this.displayNameVi,
    this.imageAsset,
    this.narrationAsset,
    this.soundAsset,
    this.matchKey,
    this.tags = const [],
  });
  final String id;
  final ContentKind kind;
  final String displayNameVi;
  final String? imageAsset;
  final String? narrationAsset;
  final String? soundAsset;
  final String? matchKey;
  final List<String> tags;

  factory ContentEntry.fromJson(Map<String, dynamic> json) => ContentEntry(
    id: json['id'] as String,
    kind: ContentKind.values.byName(json['kind'] as String),
    displayNameVi: json['displayNameVi'] as String,
    imageAsset: json['imageAsset'] as String?,
    narrationAsset: json['narrationAsset'] as String?,
    soundAsset: json['soundAsset'] as String?,
    matchKey: json['matchKey'] as String?,
    tags: List<String>.from(json['tags'] as List? ?? const []),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'kind': kind.name,
    'displayNameVi': displayNameVi,
    if (imageAsset != null) 'imageAsset': imageAsset,
    if (narrationAsset != null) 'narrationAsset': narrationAsset,
    if (soundAsset != null) 'soundAsset': soundAsset,
    if (matchKey != null) 'matchKey': matchKey,
    'tags': tags,
  };
}

class Relationship {
  const Relationship({required this.id, required this.type});
  final String id;
  final RelationshipType type;
}

class MatchPair extends Relationship {
  const MatchPair({
    required super.id,
    required this.leftId,
    required this.rightId,
  }) : super(type: RelationshipType.matchPair);
  final String leftId;
  final String rightId;
}

class FoodFor extends Relationship {
  const FoodFor({
    required super.id,
    required this.animalId,
    required this.foodId,
  }) : super(type: RelationshipType.foodFor);
  final String animalId;
  final String foodId;
}

class ParentOf extends Relationship {
  const ParentOf({
    required super.id,
    required this.parentId,
    required this.childId,
  }) : super(type: RelationshipType.parentOf);
  final String parentId;
  final String childId;
}

class GardenTransform extends Relationship {
  const GardenTransform({
    required super.id,
    required this.sourceId,
    required this.resultId,
    required this.action,
  }) : super(type: RelationshipType.gardenTransform);
  final String sourceId;
  final String resultId;
  final String action;
}

extension RelationshipJson on Relationship {
  Map<String, dynamic> toJson() {
    return switch (this) {
      MatchPair r => {
        'id': r.id,
        'type': 'match_pair',
        'leftId': r.leftId,
        'rightId': r.rightId,
      },
      FoodFor r => {
        'id': r.id,
        'type': 'food_for',
        'animalId': r.animalId,
        'foodId': r.foodId,
      },
      ParentOf r => {
        'id': r.id,
        'type': 'parent_of',
        'parentId': r.parentId,
        'childId': r.childId,
      },
      GardenTransform r => {
        'id': r.id,
        'type': 'garden_transform',
        'sourceId': r.sourceId,
        'resultId': r.resultId,
        'action': r.action,
      },
      _ => throw StateError('Unknown relationship type'),
    };
  }
}
