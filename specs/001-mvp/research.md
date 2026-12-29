# Little Explorer MVP Research

## Scope

Phase 0 research resolves the technology and design unknowns from the clarified specification without expanding MVP scope. The repository contains no Flutter scaffold or pinned SDK, so the plan records bootstrap constraints rather than fabricating versions.

## Decision: Flutter widgets for MVP scenes

**Rationale:** The five activities require taps, small choices, simple visual transitions, and local state. They do not require a continuous game loop, collision detection, particle systems, or a sprite engine. Flutter widgets provide native layout, semantics, testing, and phone/tablet responsiveness with less project complexity.

**Alternatives considered:** Flame could be reconsidered for a later activity only if measured requirements show a real game-loop or collision need. Custom native Android views would reduce Flutter consistency and violate the project direction.

## Decision: Built-in notifier state plus repositories

**Rationale:** MVP state is small: current route, current game round, settings, activity history, audio state, and session reminder state. `ValueNotifier`/`ChangeNotifier` plus repository interfaces keep state explicit and testable without committing the project to a framework whose value is not yet demonstrated.

**Alternatives considered:** Riverpod, Bloc, and Provider remain viable later if state grows across many screens or needs dependency injection at scale. They are not needed to establish the first vertical slice.

## Decision: Bundled asset content

**Rationale:** Flutter's asset bundle is the correct offline boundary for JSON content, images, narration, animal sounds, and effects. Simple visual transitions remain Flutter UI behavior; an animation asset model is not required for MVP. A single content manifest can be validated at startup/test time, while the child-facing app never depends on a network fetch.

**Alternatives considered:** Remote content and cloud storage conflict with the Constitution and offline MVP requirement. Database-backed content is unnecessary for a fixed, small release set.

## Decision: Approved mascot, narration, animal roster, and QA target

The approved mascot direction is Mầm, a small light-green sprout with a rounded body, large clear eyes, short limbs, and simple readable expressions. Final artwork remains subject to production review. Narration uses recorded human female Vietnamese voice assets with clear standard pronunciation and warm, calm, moderately slow delivery; runtime TTS is excluded. The approved initial animal roster is exactly dog, cat, cow, pig, chicken, duck, rabbit, elephant, monkey, and horse. Food and parent relationships remain explicit manifest data and may not be invented by implementation. The QA target is Android 10 (API 29)+ ARM64/arm64-v8a with a 3 GB RAM minimum target profile, portrait phone profiles with at least 720 pixels on the shorter dimension, and a recorded portrait tablet profile. Exact profiles and measurable performance thresholds are captured before sign-off; no benchmark result is implied.

## Decision: `shared_preferences` for local settings and history

**Rationale:** The model stores only simple settings and a bounded descriptive activity history. The package supports Android preferences and simple scalar/string-list values. The implementation should use the package's current non-legacy API and serialize a bounded history record explicitly. The plan must not treat preference writes as transactional or suitable for secrets.

**Alternatives considered:** SQLite/Drift/Hive add schema, migration, and dependency surface not justified by the MVP. A general database should be reconsidered only if history becomes large, query-heavy, or relational.

## Decision: `just_audio` behind one coordinator

**Rationale:** MVP needs bundled asset playback, replay, serialization of narration, effects, mute behavior, and interruption/lifecycle handling. A single app-owned coordinator prevents five games from competing over audio policy and makes pause/resume behavior testable. The coordinator must use the current package API and should avoid background playback features.

**Alternatives considered:** A smaller audio plugin may be used if it demonstrably covers local playback and interruption behavior without adding complexity. Direct platform audio code is rejected for the MVP because it would create a second implementation surface.

### Audio policy fit and boundary

The package's documented interruption behavior must be verified against the app policy during implementation. Automatic interruption handling can pause and, in some cases, resume playback; that is not sufficient as the app's complete policy because Little Explorer must not blindly resume stale narration after navigation, backgrounding, or a changed activity. The app-owned coordinator therefore stops all child-facing audio on lifecycle loss, navigation, activity change, or interruption; foreground return never auto-replays. A new narration replaces the previous narration. A short effect requested during narration is dropped, so no voice/effect overlap exists. If the package requires an audio-session companion/configuration for Android audio focus, configure only the foreground spoken-content/effects use case and record the exact dependency/API version during bootstrap. Do not enable background playback, media notifications, or a general-purpose priority/queue engine.

Required behavior to test at the coordinator boundary:

- Replaying the same prompt replaces the current narration.
- Rapid taps do not produce overlapping narration; the latest prompt wins.
- A short effect requested during narration is dropped; no effect or animal sound overlaps voice.
- `soundEnabled` is the master switch and `narrationEnabled` controls narration while sound remains enabled.
- Backgrounding, foreground resume, system interruption, and navigation away do not restart stale clips.
- Invalid asset references produce a fallback/log in development and a validation failure for release content.

## Decision: Foreground-only transient sessions

**Rationale:** The clarified product decision requires a gentle reminder and caregiver stop option at a natural boundary, while the Constitution requires natural stopping points. Count only foreground play time so backgrounding does not consume a child's session. Keep session state in memory; settings persist, but active timer progress is not product progress and should not survive a cold start.

**Alternatives considered:** Wall-clock timing would remind caregivers while the app is not being used. Persisting timer state would add surprising behavior after a restart. A hard stop or child-facing countdown would conflict with the playful, non-punitive design.

Session is distinct from Activity: an Activity is one game entry through Home/exit; a Session spans multiple activities and Home visits while the process remains alive. Home/switching games does not reset elapsed foreground time or reminder state. A caregiver Stop request ends the Session once applied at a safe boundary; the next child-facing activity starts a new transient Session. A duration change during an active Session applies only to the next Session, using the active Session's duration snapshot. A fresh cold start also creates a new transient Session.

## Decision: Explicit parent-gate state machine

**Rationale:** The confirmed three-second hold plus second tap is an accidental-access barrier. Explicit `idle`, `holding`, `confirmation`, and `entered` states make cancellation and timeout testable without implying adult authentication.

**Alternatives considered:** A PIN adds setup and reading burden; hold-only is more vulnerable to accidental access; platform authentication is outside MVP scope.

The gate transitions `idle → holding → confirmation → entered`; early release, movement cancellation, backgrounding, navigation away, and confirmation timeout reset to `idle`. It is an accidental-access barrier, not adult authentication.

## Decision: Typed MVP content contract

**Rationale:** Fixed relationship types (`match_pair`, `food_for`, `parent_of`, and `garden_transform`) cover the five games without a generic graph/query layer. Each game has a typed config union and a single manifest validator, keeping game logic simple while catching dangling references before play.

**Alternatives considered:** A free-form `relatedIds` map is too weak to validate correctness; a generic content platform is unnecessary for one world and five games.

The validator has two layers: structural validation for JSON/schema/fields/enums/unique IDs/assets, then cross-reference/game-rule validation for typed endpoints, exact-one-answer rules, choice uniqueness/counts, the Find My Family 2–3 total-candidate bound, and fixed game interaction mappings. The planned validator is reusable by tests and release checks; it is not yet implemented. The round rule does not prohibit additional valid `parent_of` relationships elsewhere in the global content graph.

## Decision: Safe settings migration

**Rationale:** Settings are local preferences, not transactional or secure storage. If stored JSON/schema data is unknown or malformed, load safe in-memory defaults while retaining the raw stored data for diagnosis. Write a migrated/new schema only after a valid caregiver setting change or explicit reset; never silently delete data during load failure.

**Alternatives considered:** Automatic destructive repair risks losing caregiver settings/history. A database migration system is unnecessary for the small MVP store.

## Decision: Portrait-only responsive layout

**Rationale:** The clarified spec fixes portrait orientation while requiring both phones and tablets. Responsive constraints should adapt scene spacing, target sizes, and composition within portrait bounds rather than multiply every screen by orientation.

**Alternatives considered:** Supporting landscape would expand layout and device testing without a current product requirement.

## Decision: Accessibility as automated and manual validation

**Rationale:** Flutter provides semantics and accessibility guideline testing. Use guideline tests for tap target size, labels, and contrast where applicable, then manually verify TalkBack, Android Accessibility Scanner, scale factors, muted audio, and color/contrast in representative phone and tablet layouts.

**Alternatives considered:** Manual review alone is too easy to regress; automated checks alone cannot judge toddler comprehension, stimulation level, or caregiver usability.

## Sources consulted

- [Flutter accessibility](https://docs.flutter.dev/ui/accessibility)
- [Flutter accessibility testing](https://docs.flutter.dev/ui/accessibility/accessibility-testing)
- [Flutter assets and images](https://docs.flutter.dev/ui/assets/assets-and-images)
- [Flutter app lifecycle](https://docs.flutter.dev/flutter-for/android-devs)
- [`shared_preferences` package](https://pub.dev/packages/shared_preferences)
- [`just_audio` package](https://pub.dev/packages/just_audio)
