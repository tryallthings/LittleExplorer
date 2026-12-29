# Little Explorer MVP Data Model and Content Contract

The model is local, bundled, typed, and descriptive. It does not represent developmental ability, scores, rankings, or a child identity. It is intentionally limited to the five MVP activities rather than becoming a generic content platform.

## ContentEntry

Represents a familiar animal, food, object, parent, or plant used by one or more activities.

| Field | Type | Rules |
|---|---|---|
| `id` | string | Required, stable, unique across bundled content; lowercase kebab-case recommended. |
| `kind` | enum | `animal`, `food`, `object`, `plant`, or `mascot`. |
| `displayNameVi` | string | Required natural Vietnamese display name. |
| `imageAsset` | asset reference | Required for visible content and must resolve to the asset manifest. |
| `narrationAsset` | asset reference | Required when the content is introduced by name or instruction. |
| `soundAsset` | asset reference? | Optional for animal or interaction sounds. |
| `matchKey` | string? | Required only for entries used by `match_pair`; two distinct entries match only when they share the same exact-identity key and `kind`. Never used to infer semantic relationships. |
| `tags` | list<string> | Optional grouping labels; not skill scores. |

Relationships are declared in typed arrays on the manifest, not in unconstrained `relatedIds` lists.

## Approved initial animal roster

The initial MVP manifest must contain exactly these ten approved animal entries. This approves the roster and Vietnamese display names, not the final images, sounds, narration recordings, or associated food/parent relationships:

| Stable ID | Vietnamese display name |
|---|---|
| `dog` | chó |
| `cat` | mèo |
| `cow` | bò |
| `pig` | lợn |
| `chicken` | gà |
| `duck` | vịt |
| `rabbit` | thỏ |
| `elephant` | voi |
| `monkey` | khỉ |
| `horse` | ngựa |

Food and parent relationships are explicit manifest records. Content authors must not infer or invent them during implementation; every configured relationship and game answer must pass the validator.

## Typed relationships

Each relationship has a stable `id`, a `type`, and typed endpoints. Every endpoint must resolve to a `ContentEntry` of the allowed kind.

| Type | Fields | Allowed endpoints | Used by |
|---|---|---|---|
| `match_pair` | `leftId`, `rightId` | Two distinct visible entries with the same non-empty `matchKey` and same `kind`; the pair represents exact visual/content identity, not a broader semantic association | Find the Match |
| `food_for` | `animalId`, `foodId` | `animal` → `food` | Feed the Friends |
| `parent_of` | `parentId`, `childId` | `animal` → `animal`; no self-reference | Find My Family |
| `garden_transform` | `sourceId`, `resultId`, `action` | `plant` → `plant`; action currently `water` | Magic Garden |

`matchKey` is a normalized content-data value used only to group an exact identity pair. It is not shown as a score or skill. Unrelated relationships such as `food_for` or `parent_of` never qualify as matches; contextual narration is supplied by the owning `GameDefinition` or `ContentEntry`, not by an untyped relationship field.

## GameDefinition and typed configurations

There is one definition for each fixed MVP game. `config.type` must match `id`; unknown fields or mismatched types fail validation.

| Game ID | Config type | Required configuration |
|---|---|---|
| `animal_discovery` | `AnimalDiscoveryConfig` | `animalIds` with at least one `animal`; each animal has name narration and an optional sound fallback policy. |
| `find_match` | `MatchConfig` | `rounds` with one `pairId` and a complete `choiceIds` list containing that pair's two endpoints plus unique distractors; `choiceCount` is bounded and equals the list length. |
| `feed_friends` | `FeedConfig` | `rounds` with one `animalId`, one `correctFoodId`, and at least two distinct `choiceFoodIds`; exactly one choice is correct for that round. |
| `find_family` | `FamilyConfig` | `rounds` with one `childId`, one `correctParentId`, and 2–3 distinct candidate `parentIds`; exactly one candidate is correct for that round. The maximum is three total candidates, including the correct parent. |
| `magic_garden` | `GardenConfig` | `transformIds` referencing `garden_transform` relationships; each action is `water` for MVP. |

Common `GameDefinition` fields:

| Field | Type | Rules |
|---|---|---|
| `id` | enum | Exactly one of the five game IDs above. |
| `titleVi` | string | Caregiver/content title; child flow must not depend on reading it. |
| `instructionAsset` | asset reference | Required bundled short instruction/prompt. |
| `interactionType` | enum | `tap` or `choice`; must match the fixed game mapping. |
| `repeatable` | bool | Always `true` for MVP. |
| `config` | typed union | Exactly one configuration type from the table above. |

Typed configuration fields:

- `MatchConfig.rounds`: each round has exactly one `pairId` and a unique `choiceIds` list. The list contains both endpoints of the configured pair and any distractors; `choiceCount` equals its length and is bounded to 3–4 choices for MVP. Initially show the pair's `leftId` as the prompt, then present the other pair endpoint and the remaining `choiceIds` as selectable choice cards. The other pair endpoint is the exactly one correct answer for that configured round; the prompt itself is not selectable. Distractors cannot share that pair's `matchKey`.
- `FeedConfig.rounds`: each round has exactly one `animalId`, one `correctFoodId`, and at least two unique `choiceFoodIds`. `correctFoodId` must be included and must resolve to a valid `food_for` relationship for the target animal. Exactly one choice in that round may be a valid `food_for` answer; other choices are distractors and must not be valid `food_for` answers for that animal. The content graph may contain additional valid `food_for` relationships for the animal when they are not included in the round's choices.
- `FamilyConfig.rounds`: each round has one `childId`, one `correctParentId`, and 2–3 unique `parentIds`. The maximum is three total parent-choice candidates, including the correct parent; smaller sets are allowed for the age/content band. `correctParentId` must be included and must resolve to a valid `parent_of` relationship for the child. Exactly one candidate in that round may qualify as a valid parent; other candidates are distinct distractors and must not be valid `parent_of` parents for that child. The content graph may contain additional valid `parent_of` relationships for the child when they are not included in the round's candidates.
- `AnimalDiscoveryConfig.animalIds` and `GardenConfig.transformIds`: each list is non-empty, unique, and resolves to the required kind/relationship type.

## Representative bundled JSON

The following code block is an intentionally non-valid schema illustration and must not be copied into the production manifest. It does not approve final production artwork, recordings, media files, or food/parent relationship entries. Example-only entries such as `fish` and `cat-baby` below are not part of the approved ten-animal roster and do not establish production relationships. The actual bundled manifest must contain exactly the approved ten-animal roster and pass the validator rules above.

```json
{
  "schemaVersion": 1,
  "contents": [
    {
      "id": "cat",
      "kind": "animal",
      "displayNameVi": "Con mèo",
      "imageAsset": "images/animals/cat.webp",
      "narrationAsset": "audio/vi/content/cat-name.mp3",
      "soundAsset": "audio/sfx/animals/cat-meow.mp3"
    },
    {
      "id": "fish",
      "kind": "food",
      "displayNameVi": "Con cá",
      "imageAsset": "images/food/fish.webp",
      "narrationAsset": "audio/vi/content/fish-name.mp3"
    },
    {
      "id": "cat-baby",
      "kind": "animal",
      "displayNameVi": "Mèo con",
      "imageAsset": "images/animals/cat-baby.webp",
      "narrationAsset": "audio/vi/content/cat-baby-name.mp3"
    },
    {
      "id": "seedling",
      "kind": "plant",
      "displayNameVi": "Mầm",
      "imageAsset": "images/plants/seedling.webp",
      "narrationAsset": "audio/vi/content/seedling-name.mp3"
    },
    {
      "id": "flower",
      "kind": "plant",
      "displayNameVi": "Bông hoa",
      "imageAsset": "images/plants/flower.webp",
      "narrationAsset": "audio/vi/content/flower-name.mp3"
    },
    {
      "id": "cat-card-a",
      "kind": "object",
      "displayNameVi": "Thẻ con mèo",
      "imageAsset": "images/objects/cat-card-a.webp",
      "narrationAsset": "audio/vi/content/cat-card-a-name.mp3",
      "matchKey": "cat-card"
    },
    {
      "id": "cat-card-b",
      "kind": "object",
      "displayNameVi": "Thẻ con mèo",
      "imageAsset": "images/objects/cat-card-b.webp",
      "narrationAsset": "audio/vi/content/cat-card-b-name.mp3",
      "matchKey": "cat-card"
    },
    {
      "id": "ball",
      "kind": "object",
      "displayNameVi": "Quả bóng",
      "imageAsset": "images/objects/ball.webp",
      "narrationAsset": "audio/vi/content/ball-name.mp3"
    },
    {
      "id": "carrot",
      "kind": "food",
      "displayNameVi": "Củ cà rốt",
      "imageAsset": "images/food/carrot.webp",
      "narrationAsset": "audio/vi/content/carrot-name.mp3"
    },
    {
      "id": "dog",
      "kind": "animal",
      "displayNameVi": "Con chó",
      "imageAsset": "images/animals/dog.webp",
      "narrationAsset": "audio/vi/content/dog-name.mp3"
    }
  ],
  "relationships": [
    { "id": "cat-eats-fish", "type": "food_for", "animalId": "cat", "foodId": "fish" },
    { "id": "cat-parent-of-cat-baby", "type": "parent_of", "parentId": "cat", "childId": "cat-baby" },
    { "id": "seedling-to-flower", "type": "garden_transform", "sourceId": "seedling", "resultId": "flower", "action": "water" },
    { "id": "cat-card-match", "type": "match_pair", "leftId": "cat-card-a", "rightId": "cat-card-b" }
  ],
  "games": [
    {
      "id": "animal_discovery",
      "titleVi": "Khám phá con vật",
      "instructionAsset": "audio/vi/instructions/animal-discovery.mp3",
      "interactionType": "tap",
      "repeatable": true,
      "config": { "type": "AnimalDiscoveryConfig", "animalIds": ["cat", "dog"] }
    },
    {
      "id": "find_match",
      "titleVi": "Tìm cặp giống nhau",
      "instructionAsset": "audio/vi/instructions/find-match.mp3",
      "interactionType": "choice",
      "repeatable": true,
      "config": {
        "type": "MatchConfig",
        "choiceCount": 3,
        "rounds": [{ "pairId": "cat-card-match", "choiceIds": ["cat-card-a", "cat-card-b", "ball"] }]
      }
    },
    {
      "id": "feed_friends",
      "titleVi": "Cho bạn ăn",
      "instructionAsset": "audio/vi/instructions/feed-friends.mp3",
      "interactionType": "choice",
      "repeatable": true,
      "config": {
        "type": "FeedConfig",
        "rounds": [{ "animalId": "cat", "correctFoodId": "fish", "choiceFoodIds": ["fish", "carrot"] }]
      }
    },
    {
      "id": "find_family",
      "titleVi": "Tìm gia đình",
      "instructionAsset": "audio/vi/instructions/find-family.mp3",
      "interactionType": "choice",
      "repeatable": true,
      "config": {
        "type": "FamilyConfig",
        "rounds": [{ "childId": "cat-baby", "correctParentId": "cat", "parentIds": ["cat", "dog"] }]
      }
    },
    {
      "id": "magic_garden",
      "titleVi": "Khu vườn kỳ diệu",
      "instructionAsset": "audio/vi/instructions/magic-garden.mp3",
      "interactionType": "tap",
      "repeatable": true,
      "config": { "type": "GardenConfig", "transformIds": ["seedling-to-flower"] }
    }
  ]
}
```

## Validation rules

The bundled manifest validator must fail fast during development/test and report a path plus reason for each error:

- JSON is well-formed, has the supported `schemaVersion`, and has no duplicate object keys where the parser can detect them.
- Every content, relationship, game, and asset reference ID is unique and stable; all references resolve.
- Every `ContentEntry` has the required fields for its kind and every required asset is present in the asset manifest.
- The initial MVP manifest contains exactly the ten approved animal IDs in the roster section; the mascot entry is named `Mầm` and uses kind `mascot`. Final image, sound, and narration files remain subject to production review.
- `match_pair` endpoints are visible, distinct, same-kind entries with the same non-empty `matchKey`; each configured pair exists exactly once. MatchConfig includes both endpoints in choices, has no duplicate choices, has a bounded supported choice count, and no distractor shares the pair's `matchKey`.
- `food_for` has an animal source and food target; each FeedConfig round has a present `correctFoodId`, at least two unique food choices, exactly one valid intended answer within that choice set, and no missing, duplicate, wrong-kind, dangling, or second-correct choice. Additional global `food_for` relationships are allowed outside the round.
- `parent_of` connects two distinct animals; each FamilyConfig round has a present `correctParentId`, 2–3 unique candidate parents, exactly one valid parent candidate within that candidate set, and no missing, duplicate, wrong-kind, dangling, or second-correct candidate. Additional global `parent_of` relationships are allowed outside the round.
- `garden_transform` connects plants, uses only the approved `water` action, and each GardenConfig transform exists exactly once.
- Each game has the correct typed config, valid `interactionType`, at least one content/relationship item, and `repeatable: true`.
- No asset reference is an HTTP URL, device path, or undeclared file.
- The validator must reject malformed JSON, missing required fields, invalid enum values, duplicate IDs, dangling relationships, invalid game configuration, and missing media.

## Content and asset contract

Stable paths use lowercase kebab-case IDs and fixed directories:

```text
assets/
├── game_data/
│   ├── content_manifest.json
│   └── schema_version.json       # parser/schema metadata only; not a content reference list
├── images/
│   ├── animals/<content-id>.webp
│   ├── food/<content-id>.webp
│   ├── objects/<content-id>.webp
│   ├── plants/<content-id>.webp
│   └── mascot/<content-id>.webp
└── audio/
    ├── vi/content/<content-id>-name.mp3
    ├── vi/instructions/<game-id>.mp3
    ├── vi/feedback/<feedback-id>.mp3
    └── sfx/<category>/<content-id>-<event>.mp3
```

`content_manifest.json` is the single source of truth for content IDs, relationships, game configurations, and referenced asset paths. `schema_version.json` contains only the supported manifest/schema version and validator metadata; it does not declare content or assets. The validator checks image, narration, sound, and game-data references directly against `content_manifest.json` and the bundled files.

Development may use clearly labeled placeholder media only when `content_manifest.json` marks the reference as `placeholder`; the validator permits placeholders for bootstrap/game-rule work but release validation rejects required placeholders. Missing or invalid media must not crash child play: development builds show/log a neutral fallback and fail validation; release readiness fails until required approved media exists. The approved mascot direction, recorded-human narration policy, and ten-animal roster do not imply that final production assets or relationship entries already exist or are approved.

## ActivityHistoryEntry

Represents one descriptive play event stored locally.

| Field | Type | Rules |
|---|---|---|
| `activityId` | string | Must reference a fixed `GameDefinition`. |
| `openedAt` | ISO-8601 timestamp | Local timestamp captured when the activity opens. |
| `played` | bool | Record is created when the activity opens with `false`, then updated to `true` when the first playable state is reached; never a score. |

Storage keeps at most 100 recent entries. When adding the 101st entry, discard the oldest entry. Reset deletes all history entries through the parent area.

## CaregiverSettings

Minimal local preferences controlled by the parent area.

| Field | Type | Rules |
|---|---|---|
| `soundEnabled` | bool | Master child-facing audio switch; defaults to true. When false, no narration, animal sound, or effect plays. |
| `narrationEnabled` | bool | Defaults to true; when false and `soundEnabled` is true, narration is suppressed while visual feedback and allowed non-voice effects remain available. |
| `sessionDurationMinutes` | int? | Null means no duration reminder; otherwise a bounded positive value selected from product-approved options. |
| `sessionReminderEnabled` | bool | Defaults to false unless a duration is selected. |
| `schemaVersion` | int | Used for safe local migration; unknown or invalid stored data remains untouched and is represented in memory by safe defaults. A new schema is written only after a valid caregiver setting change or explicit reset. |

No PIN, account identifier, location, microphone sample, camera image, analytics ID, or remote token is stored.

## SessionState

Transient in-memory state, not persisted as progress.

| Field | Type | Rules |
|---|---|---|
| `startedAt` | timestamp | Set when the first child-facing activity is entered after a fresh app process/cold start or explicit caregiver session restart. |
| `foregroundStartedAt` | timestamp? | Used to accumulate foreground-only play time. |
| `activeForegroundDuration` | duration | Excludes background/inactive time. |
| `duration` | duration? | Snapshot loaded when the Session starts; a caregiver duration change applies to the next Session. Null means no timer/reminder. |
| `reminderState` | enum | `not_due`, `pending_boundary`, or `shown`. |
| `stopRequested` | bool | Caregiver request applied at the current or next natural boundary. |
| `activeActivityId` | string? | Current activity for lifecycle recovery only. |

## GateState

Transient parent-gate state; it is never persisted and is not authentication.

`idle → holding → confirmation → entered` is the success path. Releasing early, moving outside the hold target, backgrounding, navigating away, or timing out returns to `idle` with no entry. A successful hold presents the confirmation step; a second tap within the short confirmation window enters the parent area, otherwise the gate resets. This is an accidental-access barrier, not strong adult authentication.

## Relationships and state transitions

```text
GameDefinition ──uses──> ContentEntry and typed relationships
GameDefinition ──creates──> ActivityHistoryEntry
CaregiverSettings ──configures──> SessionState
SessionState ──controls──> AudioCoordinator and navigation
GateState ──guards──> ParentArea
```

Activity lifecycle: `not_started → active → repeated_or_completed → exited`. Home or switching games exits the current activity and may reset its transient game state, but it does not end the surrounding SessionState. A caregiver Stop request sets `stopRequested`, is applied at the current or next safe boundary, then ends the SessionState and returns Home; the next child-facing activity creates a new SessionState. Any activity state can transition to `exited` through the home/exit control or lifecycle interruption. No failure state exists. A missing asset transitions to a non-crashing fallback and is recorded for development validation, not shown as punishment.
