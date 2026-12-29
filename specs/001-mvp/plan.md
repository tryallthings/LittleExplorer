# Implementation Plan: Little Explorer MVP

**Branch**: `001-mvp` | **Date**: 2026-12-29 | **Spec**: [spec.md](./spec.md)

## Summary

Build a single Flutter Android application for the Wonder Garden MVP. The app will bundle all content and audio, use Flutter widgets for the five simple touch-based activities, persist only caregiver settings and descriptive activity history locally, and expose a small shared foundation for navigation, audio, interaction feedback, and lifecycle handling.

The plan deliberately avoids Flame, a backend, accounts, analytics, network content, and a large state-management framework. The target is Android 10+ on phones and tablets in portrait orientation, with caregiver-only controls protected by the clarified two-step adult gate.

## Technical Context

**Language/Version**: Dart with Flutter stable; exact Flutter/Dart SDK version pinned during project bootstrap because this repository has no existing Flutter scaffold.

**Primary Dependencies**: Flutter SDK; `shared_preferences` using its current non-legacy API for small local settings/history; `just_audio` for bundled narration, animal sounds, interruption handling, and serialized playback. No Flame or backend dependency.

**Storage**: Android app-private local preferences. Settings are scalar values; activity history is a bounded JSON string or string-list record keyed by stable activity IDs. No secrets, child media, account data, or remote sync.

**Testing**: Dart unit tests for content and game rules; Flutter widget tests for navigation, gestures, semantics, parent gate, settings, and feedback; Android emulator/device validation for offline launch, audio, lifecycle, persistence, portrait phone/tablet layouts, and accessibility review.

**Target Platform**: Android 10 or newer; Android phones and tablets; portrait-only; offline-first.

**Project Type**: Flutter mobile application.

**Performance Goals**: Target Android 10 (API 29)+ ARM64/arm64-v8a devices with a minimum 3 GB RAM profile. Phone QA uses portrait profiles with at least 720 pixels on the shorter display dimension; tablet QA uses a recorded portrait emulator or physical-device profile. Before performance sign-off, record device model/profile, OS/API, screen dimensions/density, available RAM profile, build, and test results. Measure launch, interaction response, memory behavior, audio start/replacement, absence of clipped controls/crashes/dead ends, and visibly disruptive frame drops; agree measurable pass/fail thresholds before sign-off and do not fabricate benchmark results.

**Constraints**: No network permission or remote content in MVP; no camera, microphone, location, ads, tracking, purchases, accounts, or AI runtime; all child flows must be interruptible, replayable, readable without text, and usable with large forgiving targets; narration must not overlap confusingly.

**Scale/Scope**: One Wonder Garden world, mascot Mầm, exactly the ten approved animals and related objects, five mini-games, one child-facing home scene, one parent area, bundled Vietnamese content, and a small local history. This is a vertical-slice MVP, not a content platform.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

- **Child-centered design**: PASS. Flutter widget scenes, large semantic targets, one primary action at a time, forgiving gestures, replay, interruption, and natural exit are first-class design constraints.
- **Playful exploration**: PASS. No scores, child-facing countdowns, streaks, failure screens, forced progression, or punitive feedback are included in the design.
- **Vietnamese language-rich content**: PASS. Content entries map to bundled Vietnamese narration and contextual sounds; speech recognition and AI dialogue remain excluded.
- **Privacy and offline safety**: PASS. Bundled assets and local-only settings/history require no network, account, camera, microphone, location, or analytics service.
- **Positive and accessible feedback**: PASS. A single audio coordinator serializes narration, sound controls are shared, effects are restrained, and semantics/tap-target tests are planned.
- **Modular Flutter architecture**: PASS. Shared services and independent game modules are separated; Flame and unnecessary package complexity are rejected.
- **Spec-driven and verifiable delivery**: PASS. The plan, research, data model, quickstart, tests, and later tasks will be checked against the clarified spec.
- **Caregiver partnership**: PASS. Parent controls are isolated behind the two-step gate; session reminders stop at natural boundaries; progress is descriptive and non-diagnostic.

## Phase 0: Research Summary

Research decisions are recorded in [research.md](./research.md). Key outcomes:

1. Use Flutter widgets rather than Flame because the MVP scenes need taps, simple choices, and forgiving interactions, not a continuous game loop or collision engine.
2. Use a small repository/service layer with Flutter's built-in `ValueNotifier`/`ChangeNotifier` primitives rather than adding a state-management framework before the app has demonstrated a need.
3. Use bundled Flutter assets for all MVP content and audio; never fetch child-facing content at runtime. The mascot direction is Mầm: a small light-green sprout with a rounded body, large clear eyes, short limbs, and simple readable expressions. Final artwork remains pending production and review; outfits, customization, evolution, and complex mascot animation systems are excluded.
4. Use `shared_preferences` for the deliberately small, non-sensitive settings/history store, with an explicit reset operation and a bounded history.
5. Use recorded human female Vietnamese narration assets, bundled locally and mapped through the content manifest/audio mapping layer. Establish recording, stable naming, quality-check, and approval workflow before release; do not use runtime TTS. Use `just_audio` behind an app-owned audio coordinator so narration, sounds, mute state, interruptions, and disposal do not leak into individual games.

## Phase 1: Design

### Architecture

The app is a single Flutter project with five independently testable game modules and shared services:

- `app/`: bootstrap, theme, portrait configuration, route/navigation shell, lifecycle observer.
- `core/audio/`: one foreground audio coordinator, asset lookup, master mute/narration settings, replacement policy, interruption/disposal handling.
- `core/content/`: local content loader, schema validation, stable IDs, asset references, relationship lookup.
- `core/progress/`: settings/history repository and reset operation.
- `core/interaction/`: forgiving tap/choice helpers, hint timing, feedback policy, adult-gate state machine.
- `features/home/`: Wonder Garden home scene and activity entry points.
- `features/parent_area/`: adult gate, sound/narration settings, session reminder/stop controls, activity history, reset.
- `games/animal_discovery/`, `find_match/`, `feed_friends/`, `find_family/`, `magic_garden/`: game-specific state and widgets using shared services.
- `shared/models/` and `shared/widgets/`: domain models, accessible controls, common feedback and scene primitives.

Games receive content and service interfaces rather than directly reading storage or constructing audio players. This keeps game rules unit-testable and prevents a game from adding permissions, network calls, or incompatible feedback behavior.

Activity history is descriptive only: create one record when an Activity opens with `played=false`, update it to `played=true` when the first playable state is reached, and do not track rounds or ability. Keep at most 100 recent records and discard the oldest when adding a new one; reset removes the records through the parent area.

### State and lifecycle

Use immutable domain records where practical and `ValueNotifier`/`ChangeNotifier` for small screen-local state. Repositories expose asynchronous load/save operations but the UI owns only transient view state. `WidgetsBindingObserver` maps app lifecycle changes to the audio coordinator and active session controller: pause or stop active playback on loss of foreground, restore a coherent screen on resume, and never discard persisted history because of an interruption.

### Game interaction mapping

The five fixed games use only the interactions required by the spec: Animal Discovery = `tap`; Find the Match = `choice`; Feed the Friends = `choice`; Find My Family = `choice`; Magic Garden = `tap`. Forgiving drag is not part of the MVP data contract because no game currently requires it.

### Audio policy

All narration and effects are local asset sources. There is no background music and no background playback in MVP. A shared foreground coordinator exposes only the small operations needed by games: play narration, request a short effect, stop child-facing audio, pause/stop for lifecycle, and apply sound/narration settings.

- Replaying narration stops/replaces the current narration before starting the new clip.
- Rapid repeated taps are serialized by replacement: the latest requested narration wins; stale narration must not continue after navigation or content changes.
- A short effect or animal sound requested while narration is active is dropped, not mixed or queued. No sound effect/animal sound plays concurrently with narration.
- `soundEnabled` is the master switch: false means no child-facing audio. `narrationEnabled` suppresses narration when sound is enabled; visual feedback remains available in both cases.
- On background/inactive/lifecycle loss, navigation, activity change, or audio-focus/system interruption, all child-facing audio stops. Foreground resume does not replay stale clips; the active screen may explicitly request a new prompt.
- Navigation away stops active child audio and disposes screen-scoped listeners.
- Missing or invalid audio assets use a neutral visual/logged fallback in development and fail manifest/release validation; they never crash child play.

The selected audio package and any required audio-session configuration must be validated against its current documented API during implementation. The coordinator owns that integration so package-specific interruption behavior does not leak into game code.

### Interaction and accessibility

Use tappable widgets and forgiving choice targets. Every actionable control has a meaningful semantic label, a minimum 48x48 logical tap target, sufficient contrast, and a visual/audio response. Child-facing controls avoid text dependence. The parent gate is a three-second hold followed by a second tap; the parent area is not reachable from ordinary child activity controls without that sequence.

### Parent session behavior

Caregiver settings include sound/narration preference, a configured session duration/reminder, and reset. A supervised Session starts when the first child-facing activity is entered after a fresh app process/cold start or explicit caregiver session restart. It can contain multiple activities and Home visits. Home or switching games ends only the current Activity; it does not reset elapsed foreground time or reminder state. The Session ends when a caregiver Stop request is applied at a safe boundary, on app process termination, or on a fresh cold start. After Stop has ended the Session, the next child-facing activity starts a new Session; the app does not infer a continued session from the prior one.

The duration counts foreground play time only. Background, inactive, paused, and interrupted time is excluded and suspends accumulation. When the duration is reached, the state becomes `pending_boundary`; the app shows at most one gentle reminder per Session at the next natural boundary. A natural boundary is after the current touch response, narration, and short feedback animation complete while the game is idle/awaiting the next action. Home/exit is always a valid stop boundary. Endless/repeatable Animal Discovery and Magic Garden reach a boundary after each tap's response/animation when idle; they do not require finite rounds. The app never shows a child-facing countdown or abrupt failure state.

The caregiver stop request is applied at the current or next safe boundary, never by cutting narration or feedback mid-response, then ends the Session and returns to Home. If no duration is configured, no timer or reminder is created. A session-duration setting changed while a Session is active applies to the next Session; the active Session keeps the duration snapshot and reminder state it started with. Background/resume keeps the Session if the process remains alive, resumes foreground accumulation coherently, and does not replay stale audio. Session state is transient and is not restored as progress across a cold start.

The parent gate is an accidental-access barrier, not strong adult authentication. Its state machine is `idle → holding → confirmation → entered`; early release, pointer movement outside the target, backgrounding, navigation away, or confirmation timeout resets to `idle`. A second tap within the confirmation window enters the parent area; otherwise it resets without exposing settings.

### Content and asset validation

The typed content and asset contract is defined canonically in [data-model.md](./data-model.md). Structural validation checks well-formed JSON, schema version, required fields, enums, unique IDs, and asset-reference shape. Cross-reference/game-rule validation then checks typed relationship endpoints, exact-one-answer rules, choice uniqueness/counts, the Find My Family limit of 2–3 total parent candidates per round, game mappings, and required files. A planned small Dart validator is reused by tests and release checks; it rejects malformed JSON, duplicate IDs, dangling typed relationships, wrong game config types, invalid enum values, missing image/narration/sound/game-data references, undeclared URLs/paths, and required placeholders in release content.

Settings migration keeps unknown or malformed stored data untouched and supplies safe in-memory defaults. A new schema is written only after a valid caregiver setting change or explicit reset; migration failure never silently deletes raw settings/history.

### Approved content and production gates

The initial animal roster is exactly the ten entries defined in [data-model.md](./data-model.md): dog, cat, cow, pig, chicken, duck, rabbit, elephant, monkey, and horse. The manifest must explicitly author and validate food and parent relationships; implementation may not invent game answers. Narration uses recorded human female Vietnamese voice assets with short, clear, warm, calm, moderately slow delivery for children approximately 18–36 months old. Final mascot artwork, narration recordings, animal media, relationship entries, and asset approvals remain delivery work and are not claimed to exist.

### Rejected alternatives

- **Flame**: rejected for MVP because the specified interactions do not require a game loop, sprite system, or collision engine; it would add rendering and testing complexity.
- **Backend/cloud sync**: rejected because the Constitution requires offline-first play and excludes accounts, analytics, and cloud sync.
- **Skill map/proficiency scoring**: rejected because the clarified product decision is a simple activity history and the Constitution prohibits diagnostic/comparative progress framing.
- **Large state-management framework**: rejected until the small local state surface demonstrates a need; repositories and notifiers preserve replaceability.
- **General-purpose database**: rejected because the local model is small, non-relational, and resettable; a database would add schema/migration cost without MVP value.

## Project Structure

### Documentation (this feature)

```text
specs/001-mvp/
├── plan.md
├── research.md
├── data-model.md
├── quickstart.md
└── contracts/          # Not created: no external API or integration contract in MVP
```

### Source Code (repository root)

```text
lib/
├── app/
├── core/
│   ├── audio/
│   ├── content/
│   ├── interaction/
│   └── progress/
├── features/
│   ├── home/
│   └── parent_area/
├── games/
│   ├── animal_discovery/
│   ├── feed_friends/
│   ├── find_family/
│   ├── find_match/
│   └── magic_garden/
└── shared/
    ├── models/
    ├── widgets/
    └── services/

assets/
├── audio/
├── game_data/
└── images/

test/
├── unit/
└── widget/

integration_test/
```

**Structure Decision**: Use one Flutter application with feature folders for each game and only the shared core services needed for audio, content validation, persistence, lifecycle, and reusable interaction/accessibility. Keep `content_manifest.json` as the sole content/reference authority; simple visual animations are Flutter UI behavior rather than a required animation asset model. Tests use ordinary unit/widget tests plus the conventional `integration_test/` package for device scenarios. No backend or separate package is introduced for MVP.

### Validation coverage required before task generation

- Content validator: duplicate IDs, malformed JSON, invalid enums, invalid typed relationships, missing assets, and invalid game configurations.
- Persistence: history bound/reset and settings schema migration with unknown-version safe defaults.
- Audio/lifecycle: replay replacement, rapid taps, navigation away, background/foreground, interruption, mute/narration settings, and invalid assets.
- Session: foreground-only timing, no-duration behavior, one reminder per session, natural boundary, caregiver stop, background, and cold start.
- Parent gate: hold success, early release, movement cancellation, confirmation success, confirmation timeout, background reset, and ordinary child taps.
- Device/UI: offline launch, portrait phone/tablet layouts, semantics, tap targets, TalkBack/accessibility review, and all five child flows.

## Complexity Tracking

No Constitution violations require justification. The only notable design choice that adds a dependency is the shared audio coordinator around `just_audio`; it is justified by the MVP's bundled narration, replay, interruption, and non-overlap requirements.

## Post-Design Constitution Check

- **Child-centered, calm, and accessible**: PASS. The data model and architecture do not permit a game to require reading, speech, precision dragging, countdowns, or punitive outcomes.
- **Offline/privacy**: PASS. Data model contains no account, network, device sensor, or remote-content entity; asset references resolve only to bundled files.
- **Modular Flutter**: PASS. Games depend on shared interfaces and remain independently testable; no unnecessary renderer or backend is introduced.
- **Caregiver partnership**: PASS. Settings/history are separated from child play, the adult gate is explicit, and session handling stops naturally.
- **Verifiability**: PASS. Quickstart scenarios cover offline launch, all five games, audio, lifecycle, gate, persistence, reset, portrait phone/tablet layouts, and accessibility.
