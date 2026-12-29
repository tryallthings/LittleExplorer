import 'package:flutter_test/flutter_test.dart';
import 'package:little_explorer/core/content/content_validator.dart';
import 'package:little_explorer/core/content/game_definitions.dart';
import 'package:little_explorer/core/content/models.dart';

void main() {
  ContentManifest manifest({
    List<Relationship> relationships = const [],
    List<GameDefinition> games = const [],
  }) => ContentManifest(
    entries: const [
      ContentEntry(
        id: 'a',
        kind: ContentKind.animal,
        displayNameVi: 'A',
        soundAsset: 'assets/audio/a.mp3',
      ),
      ContentEntry(
        id: 'b',
        kind: ContentKind.animal,
        displayNameVi: 'B',
        soundAsset: 'assets/audio/b.mp3',
      ),
    ],
    relationships: relationships,
    games: games,
  );
  test('rejects duplicate content ids', () {
    expect(
      () => ContentValidator.validate(manifest().copyWithDuplicate()),
      throwsA(isA<ContentValidationException>()),
    );
  });
  test('rejects invalid garden action', () {
    expect(
      () => ContentValidator.validate(
        manifest(
          relationships: [
            const GardenTransform(
              id: 'g',
              sourceId: 'a',
              resultId: 'b',
              action: 'dig',
            ),
          ],
        ),
      ),
      throwsA(isA<ContentValidationException>()),
    );
  });
  test('rejects release placeholders', () {
    expect(
      () => ContentValidator.validate(
        ContentManifest(
          entries: const [],
          relationships: const [],
          games: const [],
          developmentPlaceholders: true,
        ),
        release: true,
      ),
      throwsA(isA<ContentValidationException>()),
    );
  });
}

extension on ContentManifest {
  ContentManifest copyWithDuplicate() => ContentManifest(
    entries: [...entries, entries.first],
    relationships: relationships,
    games: games,
  );
}
