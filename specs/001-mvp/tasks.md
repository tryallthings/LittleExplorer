---

description: "Dependency-ordered implementation tasks for Little Explorer MVP"
---

# Tasks: Little Explorer MVP

**Input**: Design documents from `/specs/001-mvp/`

**Prerequisites**: `plan.md`, `spec.md`, `research.md`, `data-model.md`, and `quickstart.md`

**Scope**: Flutter Android 10+ application; Wonder Garden; mascot MÃƒÂ¡Ã‚ÂºÃ‚Â§m; exactly the ten animals in the approved roster in `data-model.md` and related objects; five fixed mini-games; offline/local-only; caregiver-supervised; portrait phone/tablet layouts. No backend, Flame, accounts, analytics, network content, AI runtime, ads, purchases, multiplayer, or proficiency map.

**Approved product decisions and remaining delivery gates**: Use the approved MÃƒÂ¡Ã‚ÂºÃ‚Â§m direction, recorded-human Vietnamese narration policy, ten-animal roster, and Android/QA target. Do not invent food/parent relationships or claim final artwork, recordings, media, exact QA profiles, or performance results; complete their production/review tasks before release-content sign-off.

## Phase 1: Setup

**Purpose**: Create the minimum Flutter project and repository layout required by the plan.

- [X] T001 Create the Flutter Android project scaffold and package metadata in `pubspec.yaml`, `android/`, and `lib/` using the repository-approved Flutter/Dart SDK versions; do not add packages beyond the plan.
- [X] T002 Configure Android 10+ support and portrait-only orientation in `android/app/src/main/AndroidManifest.xml` and the Android project configuration without adding network permissions.
- [X] T003 Configure the approved Flutter dependencies, bundled asset directories, and test tooling in `pubspec.yaml` for `shared_preferences`, `just_audio`, `assets/audio/`, `assets/game_data/`, `assets/images/`, `test/`, and `integration_test/`.
- [X] T004 Create the feature-oriented source and test directories from `plan.md` under `lib/`, `test/unit/`, `test/widget/`, and `integration_test/`; keep the directories empty of product behavior until the foundational tasks are complete.

**Checkpoint**: The scaffold is present, Android configuration is portrait-only and offline-safe, and the planned dependencies/assets are declared.

---

## Phase 2: Foundational

**Purpose**: Implement shared typed content, validation, persistence, audio, lifecycle, accessibility, and navigation foundations before game work.

**CRITICAL**: All user-story phases depend on this phase.

- [X] T005 [P] Define immutable content and relationship models in `lib/core/content/models.dart`, citing `data-model.md` fields `ContentEntry.id`, `ContentEntry.kind`, `ContentEntry.displayNameVi`, `ContentEntry.imageAsset`, `ContentEntry.narrationAsset`, `ContentEntry.soundAsset`, `ContentEntry.matchKey`, `ContentEntry.tags`, `match_pair.id`, `match_pair.type`, `match_pair.leftId`, `match_pair.rightId`, `food_for.id`, `food_for.type`, `food_for.animalId`, `food_for.foodId`, `parent_of.id`, `parent_of.type`, `parent_of.parentId`, `parent_of.childId`, `garden_transform.id`, `garden_transform.type`, `garden_transform.sourceId`, `garden_transform.resultId`, and `garden_transform.action` as the canonical definitions.
- [X] T006 [P] Define typed game configuration models in `lib/core/content/game_definitions.dart`, citing `data-model.md` fields `GameDefinition.id`, `GameDefinition.titleVi`, `GameDefinition.instructionAsset`, `GameDefinition.interactionType`, `GameDefinition.repeatable`, `GameDefinition.config`, `AnimalDiscoveryConfig.animalIds`, `MatchConfig.choiceCount`, `MatchConfig.rounds`, `MatchConfig.round.pairId`, `MatchConfig.round.choiceIds`, `FeedConfig.rounds`, `FeedConfig.round.animalId`, `FeedConfig.round.correctFoodId`, `FeedConfig.round.choiceFoodIds`, `FamilyConfig.rounds`, `FamilyConfig.round.childId`, `FamilyConfig.round.correctParentId`, `FamilyConfig.round.parentIds` with 2ÃƒÂ¢Ã¢â€šÂ¬Ã¢â‚¬Å“3 total candidates, and `GardenConfig.transformIds`/`garden_transform.action`.
- [X] T007 Implement the bundled manifest loader and two-layer validator in `lib/core/content/content_loader.dart` and `lib/core/content/content_validator.dart`, with structural checks and cross-reference/game-rule checks defined by `data-model.md`; validate duplicate IDs, malformed JSON, enums, asset references, dangling endpoints, exact-one round answers, choice uniqueness/counts, fixed interaction mappings, and release placeholder rejection.
- [X] T008 Add the bundled content manifest contract at `assets/game_data/content_manifest.json` and schema metadata at `assets/game_data/schema_version.json`; keep content references authoritative in the manifest, mark development placeholders explicitly, and do not claim unresolved product assets are approved.
- [X] T009 [P] Implement local settings/history persistence in `lib/core/progress/settings_repository.dart`, `lib/core/progress/activity_history_repository.dart`, and `lib/core/progress/progress_models.dart`, citing `CaregiverSettings.soundEnabled`, `CaregiverSettings.narrationEnabled`, `CaregiverSettings.sessionDurationMinutes`, `CaregiverSettings.sessionReminderEnabled`, `CaregiverSettings.schemaVersion`, `ActivityHistoryEntry.activityId`, `ActivityHistoryEntry.openedAt`, and `ActivityHistoryEntry.played`; preserve unknown/malformed raw data, use safe in-memory defaults, write new schema only after a valid setting change or explicit reset, and enforce the 100-entry bound.
- [X] T010 [P] Implement the foreground-only audio coordinator in `lib/core/audio/audio_coordinator.dart` and asset lookup in `lib/core/audio/audio_asset_lookup.dart`; enforce one narration at a time, latest narration replacement, dropped effects during narration, master sound/narration settings, lifecycle/navigation stop, no stale resume, missing-asset fallback, disposal, and no background playback.
- [X] T011 [P] Implement transient session and parent-gate state in `lib/core/interaction/session_controller.dart` and `lib/core/interaction/parent_gate_controller.dart`, citing `data-model.md` fields `SessionState.startedAt`, `SessionState.foregroundStartedAt`, `SessionState.activeForegroundDuration`, `SessionState.duration`, `SessionState.reminderState`, `SessionState.stopRequested`, `SessionState.activeActivityId`, and `GateState`; implement Activity-vs-Session separation, foreground-only accumulation, one reminder per session, safe-boundary stop, StopÃƒÂ¢Ã¢â‚¬Â Ã¢â‚¬â„¢new-session behavior, next-session duration changes, cold-start reset, and the `idle ÃƒÂ¢Ã¢â‚¬Â Ã¢â‚¬â„¢ holding ÃƒÂ¢Ã¢â‚¬Â Ã¢â‚¬â„¢ confirmation ÃƒÂ¢Ã¢â‚¬Â Ã¢â‚¬â„¢ entered` gate transitions.
- [X] T012 [P] Add reusable accessible controls and feedback primitives in `lib/shared/widgets/accessible_action.dart`, `lib/shared/widgets/choice_card.dart`, and `lib/shared/widgets/feedback_view.dart`, enforcing semantic labels, at least 48x48 logical tap targets, forgiving choices, visual feedback when audio is muted, and no punitive failure state.
- [X] T013 Implement app bootstrap, portrait theme, route shell, lifecycle observer, and Home/parent route placeholders in `lib/app/app.dart`, `lib/app/routes.dart`, `lib/app/lifecycle_observer.dart`, and `lib/main.dart`; connect lifecycle changes to the audio coordinator and session controller without persisting transient session progress.
- [X] T014 [P] Add foundational unit tests in `test/unit/content_validator_test.dart`, `test/unit/content_models_test.dart`, `test/unit/settings_migration_test.dart`, `test/unit/history_repository_test.dart`, `test/unit/audio_coordinator_test.dart`, `test/unit/session_controller_test.dart`, and `test/unit/parent_gate_controller_test.dart` covering the canonical `data-model.md` rules, malformed JSON, duplicate IDs, invalid relationships/configuration, missing assets, history bounds, migration safety, audio replacement/interruption, session transitions, and gate edge cases.

**Checkpoint**: Shared models, validator, persistence, audio, lifecycle/session, gate, accessible controls, and app routing are testable without any game-specific implementation.

---

## Phase 3: User Story 1 - Wonder Garden Home and Animal Discovery (P1 MVP)

**Goal**: Let a toddler enter the Wonder Garden, discover the five activities, and tap animals to hear Vietnamese names and relevant sounds.

**Independent Test**: Launch offline in portrait, enter Animal Discovery from Home, tap each configured animal repeatedly, verify visual feedback and serialized audio, then return Home without a dead end.

### Tests for User Story 1

- [X] T015 [P] [US1] Add Animal Discovery rule and state tests in `test/unit/animal_discovery_test.dart` using `AnimalDiscoveryConfig.animalIds` and `ContentEntry` references from `data-model.md`; verify required animal kinds, replay behavior, and missing-sound fallback.
- [X] T016 [P] [US1] Add Home and Animal Discovery widget tests in `test/widget/home_test.dart` and `test/widget/animal_discovery_test.dart` for discoverable activity entry points, semantic labels, tap targets, narration requests, feedback, and immediate exit.

### Implementation for User Story 1

- [X] T017 [US1] Implement Home navigation and Wonder Garden activity entry points in `lib/features/home/home_screen.dart` and `lib/features/home/activity_entry.dart` using the shared accessible controls and fixed five-game list.
- [X] T018 [US1] Implement Animal Discovery state and widgets in `lib/games/animal_discovery/animal_discovery_controller.dart` and `lib/games/animal_discovery/animal_discovery_screen.dart`; use only `tap`, request narration through the coordinator, request an animal sound only when policy allows, and keep the activity repeatable and interruptible.
- [X] T019 [US1] Add the Animal Discovery activity-history lifecycle integration in `lib/games/animal_discovery/animal_discovery_screen.dart` and `lib/core/progress/activity_history_repository.dart`; create the descriptive record on activity open and mark it played at first playable state without scores, rounds, or proficiency.

**Checkpoint**: US1 is independently demonstrable offline with Home, Animal Discovery, audio policy, history lifecycle, and accessible exit.

---

## Phase 4: User Story 2 - Find the Match (P1)

**Goal**: Present one exact-identity matching prompt and a small choice set with gentle retryable feedback.

**Independent Test**: Load a valid `MatchConfig`, show the pair's `leftId` as the prompt, select the matching `rightId` from the choices, try distractors, and verify exactly one correct answer with no drag-and-drop or failure screen.

### Tests for User Story 2

- [X] T020 [P] [US2] Add MatchConfig validator tests in `test/unit/find_match_validator_test.dart` citing `MatchConfig.rounds`, `MatchConfig.round.pairId`, `MatchConfig.round.choiceIds`, `MatchConfig.choiceCount`, `match_pair.leftId`, `match_pair.rightId`, and `ContentEntry.matchKey` from `data-model.md`; cover missing pairs, duplicate choices, unsupported counts, absent endpoints, same-key distractors, and exactly one valid match.
- [X] T021 [P] [US2] Add Find the Match widget tests in `test/widget/find_match_test.dart` for the initial left-endpoint prompt, selectable right endpoint/distractors, gentle correct/incorrect feedback, retry, narration replacement, and accessible choice semantics.

### Implementation for User Story 2

- [X] T022 [US2] Implement deterministic MatchConfig round selection and answer evaluation in `lib/games/find_match/find_match_controller.dart`, using only the configured pair and choice set; do not add adaptive difficulty, drag, or a generic game engine.
- [X] T023 [US2] Implement the Find the Match prompt and choice UI in `lib/games/find_match/find_match_screen.dart`; initially show `leftId`, exclude it from selectable cards, present the other endpoint plus distractors, and use shared feedback/audio services.
- [X] T024 [US2] Integrate Find the Match with route navigation, activity history, and safe audio disposal in `lib/games/find_match/find_match_screen.dart` and `lib/app/routes.dart`.

**Checkpoint**: US2 is independently playable with deterministic round validation and toddler-safe choice interaction.

---

## Phase 5: User Story 3 - Feed the Friends (P1)

**Goal**: Let the child choose the intended food for an animal from at least two choices and observe positive feedback.

**Independent Test**: Load a valid FeedConfig round, show one animal and at least two food choices, verify only the configured `correctFoodId` is correct within that choice set, and retry unexpected choices without failure.

### Tests for User Story 3

- [X] T025 [P] [US3] Add FeedConfig validator tests in `test/unit/feed_friends_validator_test.dart` citing `FeedConfig.round.animalId`, `FeedConfig.round.correctFoodId`, `FeedConfig.round.choiceFoodIds`, and `food_for.animalId`/`food_for.foodId` from `data-model.md`; cover missing answer, dangling IDs, wrong kinds, duplicate choices, absent correct choice, multiple valid choices in one round, and additional valid global relationships outside the round.
- [X] T026 [P] [US3] Add Feed the Friends widget tests in `test/widget/feed_friends_test.dart` for visual/spoken cues, at least two choices, correct and unexpected selections, retry, feedback, and accessible choice labels.

### Implementation for User Story 3

- [X] T027 [US3] Implement FeedConfig round loading and round-scoped answer evaluation in `lib/games/feed_friends/feed_friends_controller.dart`; use `correctFoodId` as the selected round answer and never infer correctness from unrelated global relationships outside the configured choices.
- [X] T028 [US3] Implement Feed the Friends UI and playful result feedback in `lib/games/feed_friends/feed_friends_screen.dart` using choice widgets, narration, dropped-ineligible effects during narration, and no failure state.
- [X] T029 [US3] Integrate Feed the Friends with navigation, descriptive history, and lifecycle-safe audio disposal in `lib/games/feed_friends/feed_friends_screen.dart`.

**Checkpoint**: US3 is independently playable offline with exactly one correct configured food per round.

---

## Phase 6: User Story 4 - Find My Family (P1)

**Goal**: Let the child choose the configured parent for a baby animal from a small set of 2ÃƒÂ¢Ã¢â€šÂ¬Ã¢â‚¬Å“3 total candidates, including the correct parent.

**Independent Test**: Load a valid FamilyConfig round, present one child and 2ÃƒÂ¢Ã¢â€šÂ¬Ã¢â‚¬Å“3 total parent candidates, verify only `correctParentId` is correct in that candidate set, allow smaller age-appropriate sets, and allow retry/exit without penalty.

### Tests for User Story 4

- [X] T030 [P] [US4] Add FamilyConfig validator tests in `test/unit/find_family_validator_test.dart` citing `FamilyConfig.round.childId`, `FamilyConfig.round.correctParentId`, `FamilyConfig.round.parentIds`, and `parent_of.parentId`/`parent_of.childId` from `data-model.md`; enforce 2ÃƒÂ¢Ã¢â€šÂ¬Ã¢â‚¬Å“3 total candidates including the correct parent, cover missing answer, dangling IDs, wrong kinds, duplicate/distinctness failures, absent correct parent, multiple valid candidates in one round, and additional global relationships outside the round.
- [X] T031 [P] [US4] Add Find My Family widget tests in `test/widget/find_family_test.dart` for baby/candidate presentation, choice semantics, gentle correct/incorrect feedback, retry, narration, and immediate exit.

### Implementation for User Story 4

- [X] T032 [US4] Implement FamilyConfig round loading and round-scoped parent evaluation in `lib/games/find_family/find_family_controller.dart`; accept 2ÃƒÂ¢Ã¢â€šÂ¬Ã¢â‚¬Å“3 total configured candidates including the correct parent, use `correctParentId`, and do not impose a global single-parent rule.
- [X] T033 [US4] Implement Find My Family UI in `lib/games/find_family/find_family_screen.dart` with accessible parent choices, positive feedback, retryable behavior, and no failure state.
- [X] T034 [US4] Integrate Find My Family with navigation, descriptive history, and lifecycle-safe audio disposal in `lib/games/find_family/find_family_screen.dart`.

**Checkpoint**: US4 is independently playable with exactly one correct configured parent per round.

---

## Phase 7: User Story 5 - Magic Garden (P1)

**Goal**: Let the child tap a plant action and see a clear repeatable transformation.

**Independent Test**: Load a valid GardenConfig, tap the configured plant action, verify the `garden_transform` result and contextual feedback, repeat it, and exit safely.

### Tests for User Story 5

- [X] T035 [P] [US5] Add Magic Garden rule tests in `test/unit/magic_garden_test.dart` citing `GardenConfig.transformIds`, `GardenTransform.sourceId`, `GardenTransform.resultId`, and `GardenTransform.action` from `data-model.md`; cover non-empty unique transforms, typed plant endpoints, `water` action, and dangling references.
- [X] T036 [P] [US5] Add Magic Garden widget tests in `test/widget/magic_garden_test.dart` for the tap interaction, visible transformation, contextual narration, repeatability, semantics, and safe exit.

### Implementation for User Story 5

- [X] T037 [US5] Implement GardenConfig transform selection and repeatable state in `lib/games/magic_garden/magic_garden_controller.dart`; use only typed `garden_transform` data and keep simple animation behavior in Flutter widgets.
- [X] T038 [US5] Implement Magic Garden UI and transition feedback in `lib/games/magic_garden/magic_garden_screen.dart` with a forgiving tap target, no animation asset contract, and lifecycle-safe audio.
- [X] T039 [US5] Integrate Magic Garden with navigation and descriptive history in `lib/games/magic_garden/magic_garden_screen.dart`.

**Checkpoint**: US5 is independently playable with a repeatable tap-to-transform interaction.

---

## Phase 8: User Story 6 - Caregiver Controls, Sessions, and Local History (P1)

**Goal**: Protect caregiver controls, provide sound/session settings, enforce safe session lifecycle, and show/reset descriptive local history.

**Independent Test**: From child play, fail ordinary gate attempts, complete the hold/confirmation gate, change settings, cross Home/game boundaries, background/resume, trigger one reminder, stop at a safe boundary, restart, and verify settings/history behavior.

### Tests for User Story 6

- [X] T040 [P] [US6] Add parent-area widget tests in `test/widget/parent_area_test.dart` for three-second hold success, early release, movement cancellation, ordinary child taps, background reset, confirmation success, confirmation timeout, and no strong-authentication claim.
- [ ] T041 [P] [US6] Add session lifecycle widget/integration tests in `test/widget/session_lifecycle_test.dart` and `integration_test/session_lifecycle_test.dart` for game A ÃƒÂ¢Ã¢â‚¬Â Ã¢â‚¬â„¢ Home ÃƒÂ¢Ã¢â‚¬Â Ã¢â‚¬â„¢ game B cumulative foreground time, Home non-reset, background/resume exclusion, cold-start reset, no-duration behavior, one reminder per session, safe-boundary Stop, StopÃƒÂ¢Ã¢â‚¬Â Ã¢â‚¬â„¢new Session, and duration-change-next-session behavior.
- [ ] T042 [P] [US6] Add parent settings/history tests in `test/widget/settings_history_test.dart` for sound/narration toggles, valid setting persistence, 100-entry history bound, reset, supported migration, and unknown/malformed schema safe defaults without deleting raw data.

### Implementation for User Story 6

- [X] T043 [US6] Implement the parent gate entry flow and parent-area navigation in `lib/features/parent_area/parent_gate_view.dart` and `lib/features/parent_area/parent_area_screen.dart` using the shared `GateState` controller and no PIN/account/authentication feature.
- [X] T044 [US6] Implement caregiver sound, narration, duration, reminder, and reset controls in `lib/features/parent_area/caregiver_settings_view.dart`, applying active-session duration changes only to the next session and preserving safe visual feedback when audio is disabled.
- [X] T045 [US6] Implement activity history display/reset in `lib/features/parent_area/activity_history_view.dart` using descriptive `ActivityHistoryEntry` records only; do not display scores, proficiency, rounds, or ability claims.
- [ ] T046 [US6] Integrate session reminder presentation and caregiver Stop handling in `lib/features/parent_area/session_reminder_view.dart` and `lib/core/interaction/session_controller.dart`; honor natural boundaries, never cut narration/feedback, return Home after Stop, and start a new session on the next child-facing activity.

**Checkpoint**: US6 is independently testable for accidental-access protection, local settings/history, foreground-only sessions, reminder/stop lifecycle, and migration safety.

---

## Phase 9: Polish and Cross-Cutting Validation

**Purpose**: Complete device validation, accessibility review, content release checks, and evidence capture without expanding MVP scope.

- [X] T047 [P] Add planned content-validation fixtures under `test/fixtures/content/` for malformed JSON, duplicate IDs, invalid enums, invalid/dangling relationships, missing media, invalid game configs including Family rounds above three candidates, same-key match distractors, multiple round answers, and development placeholders; ensure `tool/validate_content.dart` is the single validator entry point.
- [X] T048 Implement the planned validator command in `tool/validate_content.dart` with `--mode development` and `--mode release`, reusing `lib/core/content/content_validator.dart`; development mode may accept explicitly marked placeholders, release mode must reject required placeholders/missing assets.
- [ ] T049 [P] Add offline, portrait phone/tablet, accessibility, audio interruption, and all-five-game integration scenarios in `integration_test/mvp_smoke_test.dart` following `quickstart.md`; do not add landscape or network scenarios.
- [X] T050 [P] Add performance measurement notes and device-profile capture in `docs/qa/mvp_device_validation.md` for Android 10/API 29+, ARM64/arm64-v8a, 3 GB RAM target profiles, portrait phones with at least 720 pixels on the shorter dimension, and a recorded portrait tablet profile; record measurable launch, interaction, memory, and audio thresholds before sign-off without fabricating results.
- [ ] T051 Run `flutter analyze`, `flutter test`, the planned development/release content-validator commands, and `flutter test integration_test`; record results and known limitations in `docs/qa/mvp_validation_report.md` without claiming success before commands actually run.
- [ ] T052 Review final bundled content, MÃƒÂ¡Ã‚ÂºÃ‚Â§m artwork, recorded narration, animal media, and relationship approvals against `spec.md Ãƒâ€šÃ‚Â§9`, `data-model.md`, and `assets/game_data/content_manifest.json`; block release validation if any required production asset or explicitly authored relationship remains unresolved.
- [X] T053 [P] Record the approved MÃƒÂ¡Ã‚ÂºÃ‚Â§m production brief and final-art review checklist in `docs/content/mascot_asset_brief.md`; keep the sprout direction, color, silhouette, expressions, and excluded customization/evolution scope explicit without creating or claiming a final asset.
- [X] T054 [P] Record the recorded-human-Vietnamese narration recording, stable naming, quality-check, and approval workflow in `docs/content/narration_recording_workflow.md`; keep runtime TTS excluded and do not claim recordings exist.
- [X] T055 [P] Prepare the exact ten-animal content review checklist and relationship-entry approval workflow in `docs/content/animal_content_review.md`; require explicit product-owner-approved `food_for` and `parent_of` manifest entries, enforce round-scoped answers and the 2ÃƒÂ¢Ã¢â€šÂ¬Ã¢â‚¬Å“3 parent-candidate bound, and reject invented relationships.

---

## Dependencies & Execution Order

### Phase Dependencies

- **Phase 1 Setup**: no dependencies.
- **Phase 2 Foundational**: depends on Phase 1 and blocks every user story.
- **US1ÃƒÂ¢Ã¢â€šÂ¬Ã¢â‚¬Å“US5**: depend on Phase 2; each is independently testable after foundation. They may be parallelized by separate owners, but share the content/audio/navigation foundation.
- **US6**: depends on Phase 2 and should integrate after the app shell exists; its lifecycle tests exercise all activities.
- **Phase 9 Polish**: depends on the desired user stories and approved pre-implementation decision gates.

### User Story Dependencies

- **US1**: Phase 2 only; recommended first vertical slice and MVP demonstration.
- **US2ÃƒÂ¢Ã¢â€šÂ¬Ã¢â‚¬Å“US5**: Phase 2 only; no game depends on another game's rules.
- **US6**: Phase 2 plus app routes; validates cross-cutting session/history behavior across US1ÃƒÂ¢Ã¢â€šÂ¬Ã¢â‚¬Å“US5.

### Within Each User Story

- Tests are written before their corresponding implementation and must fail for the missing behavior.
- Models/configuration are implemented before controllers; controllers before widgets; widgets before integration wiring.
- Each story must pass its independent test criteria before being called complete.

### Parallel Opportunities

- T005ÃƒÂ¢Ã¢â€šÂ¬Ã¢â‚¬Å“T012 can be parallelized by file ownership after T001ÃƒÂ¢Ã¢â€šÂ¬Ã¢â‚¬Å“T004, except tasks sharing the same model/validator files.
- Within each story, test files marked `[P]` can be prepared in parallel, and the five game stories can proceed in parallel after Phase 2.
- T047, T049, and T050 can be parallelized after the relevant implementation is complete.
- Do not parallelize tasks that modify the same controller, repository, manifest, or route file.

## Parallel Examples

```text
After Phase 2:
- US1: T015/T016 tests, then T017ÃƒÂ¢Ã¢â€šÂ¬Ã¢â‚¬Å“T019
- US2: T020/T021 tests, then T022ÃƒÂ¢Ã¢â€šÂ¬Ã¢â‚¬Å“T024
- US3: T025/T026 tests, then T027ÃƒÂ¢Ã¢â€šÂ¬Ã¢â‚¬Å“T029
- US4: T030/T031 tests, then T032ÃƒÂ¢Ã¢â€šÂ¬Ã¢â‚¬Å“T034
- US5: T035/T036 tests, then T037ÃƒÂ¢Ã¢â€šÂ¬Ã¢â‚¬Å“T039

After game stories are integrated:
- T047 content fixtures
- T049 device integration scenarios
- T050 device-profile/performance evidence
```

## Implementation Strategy

### MVP First

1. Complete Phase 1 and Phase 2.
2. Complete US1 as the first vertical slice.
3. Validate offline Home ÃƒÂ¢Ã¢â‚¬Â Ã¢â‚¬â„¢ Animal Discovery ÃƒÂ¢Ã¢â‚¬Â Ã¢â‚¬â„¢ audio ÃƒÂ¢Ã¢â‚¬Â Ã¢â‚¬â„¢ exit independently.
4. Add US2ÃƒÂ¢Ã¢â€šÂ¬Ã¢â‚¬Å“US5 one fixed game at a time.
5. Add US6 caregiver/session controls and cross-cutting lifecycle validation.
6. Complete Phase 9 only after unresolved content/performance/asset gates are explicitly decided.

### Scope Discipline

- Keep `content_manifest.json` as the sole content-reference authority.
- Keep game rules typed and fixed to the five MVP activities; do not create a generic game engine.
- Keep sessions transient, history descriptive, and storage local.
- Keep audio foreground-only and coordinator-owned; do not add a queue/priority engine, media notifications, or background playback.
- Do not add new product features, platforms, dependencies, or network services.

## Notes

- Every implementation task has an exact planned file path.
- `[P]` means different files and no dependency on incomplete work.
- `[US#]` maps a task to an independently testable user story.
- `data-model.md` is canonical for constrained fields and game-validator rules; tasks cite the relevant entity/field rather than redefining it.
- No task claims that the scaffold, validator, assets, tests, or commands already exist or have passed.






