# Feature Specification: Little Explorer MVP 1.0

**Feature / project:** Little Explorer MVP  
**Spec ID:** 001-mvp  
**Version:** Draft 0.2  
**Date:** 2026-12-29  
**Status:** Clarification, technical planning, and task generation complete; implementation not started  
**Platform:** Android / Flutter  

## 1. Summary

Little Explorer MVP is an offline-first Android educational play app for children approximately 18–36 months old. It provides a friendly Wonder Garden environment with a recurring mascot and five short interactive activities designed to encourage early vocabulary, listening, recognition, matching, simple relationships, and cause-and-effect exploration.

The app is intended for caregiver-supervised use. It is not a diagnostic, therapy, or developmental assessment tool.

## Clarifications

### Session 2026-12-29

- Q: Should the MVP support Android phones and tablets, or phones only? → A: Phones and tablets, with a minimum Android/device tier defined before implementation.
- Q: Should the MVP support portrait orientation only, or both portrait and landscape orientations? → A: Portrait orientation only.
- Q: What interaction should protect the caregiver-only parent area from accidental toddler access? → A: Press and hold the parent control for three seconds, then confirm with a second tap.
- Q: When a caregiver-set session duration ends, should the app show a reminder, stop child-facing activity, or do both? → A: Gentle reminder plus caregiver-configured stop option at a natural stopping point.
- Q: What minimum Android version should the MVP support? → A: Android 10 or newer.
- Q: Should MVP progress be limited to a simple activity history, or include a lightweight content/skill map? → A: Simple activity history only.
- Q: How many parent candidates may a Find My Family round contain? → A: Up to three total parent-choice candidates, including exactly one correct parent; smaller sets remain allowed for the age/content band.

## 2. Problem and Opportunity

Caregivers want simple, engaging digital activities that encourage children to notice objects, hear useful words, explore cause and effect, and participate actively rather than watch passively.

Little Explorer will offer short, predictable, child-friendly interactions with clear spoken guidance, immediate feedback, and opportunities for caregivers to extend play away from the screen.

## 3. Goals

- Let a young child explore core content using touch and audio without reading.
- Introduce familiar Vietnamese vocabulary in meaningful contexts.
- Provide simple matching, recognition, and cause-and-effect activities.
- Make interactions forgiving, positive, and easy to repeat or exit.
- Work without an internet connection.
- Give caregivers basic controls and a simple view of activity history.
- Establish a modular Flutter foundation that can support additional worlds later.

## 4. Non-Goals

- Guaranteeing measurable language or cognitive development outcomes.
- Replacing caregiver interaction, books, toys, or real-world play.
- Speech recognition, pronunciation scoring, or AI conversation with the child.
- Cloud accounts, remote analytics, social sharing, multiplayer, or content marketplace.
- Multiple complete worlds in the first release.
- Competitive scores, streaks, countdowns, or retention-driven reward loops.

## 5. Target Users and Context

### Primary user
A child approximately 18–36 months old using an Android phone or tablet with caregiver supervision.

### Secondary user
A parent or caregiver who sets up the app, controls session use, and may participate by naming objects or asking follow-up questions.

### Usage context
- Short supervised sessions.
- Child may tap unpredictably, repeat actions, leave an activity, or become distracted.
- Device may be offline.
- Audio may be muted or played in a shared family environment.

## 6. User Experience Overview

1. App opens to a simple, inviting Wonder Garden home scene.
2. Child can tap a visible activity or explore an interactive object.
3. A short spoken prompt and visual cue introduce the activity.
4. Child performs a simple touch or choice interaction.
5. The scene responds immediately with animation, sound, and contextual language.
6. The activity continues, repeats, or ends naturally.
7. Child or caregiver can return to the home scene without penalty.

The app must not force a long sequence of tasks or require the child to finish an activity before exiting.

## 7. Functional Requirements

### FR-001: Child-friendly home scene
The app shall provide a simple Wonder Garden home scene with clearly identifiable activity entry points and a recurring mascot.

**Acceptance criteria**
- Main activities can be entered with a simple tap.
- Visual layout works on agreed Android phone and tablet sizes.
- No text reading is required to choose an activity.
- Child can return to home using a clear, accessible control.

### FR-002: Animal Discovery
The app shall allow the child to tap an animal and hear its Vietnamese name and a relevant animal sound.

**Acceptance criteria**
- Each included animal has a clear visual representation, name audio, and sound asset or approved fallback.
- Repeated tapping replays the content without error.
- Audio playback does not create confusing overlapping narration.
- The activity remains usable offline.

### FR-003: Find the Match
The app shall present a simple matching activity using familiar objects or animals.

**Acceptance criteria**
- The child can select an object using a large touch target.
- Matching and non-matching actions receive gentle feedback.
- The activity does not show a failure screen or penalize repeated attempts.
- The task can be reset or replayed.

### FR-004: Feed the Friends
The app shall present an animal and a small set of familiar food choices, allowing the child to choose an appropriate food and observe a playful result.

**Acceptance criteria**
- Visual and spoken cues make the task understandable.
- Choices are limited and visually distinct.
- A selected food produces clear feedback.
- Unexpected choices are handled gently and can be retried.

### FR-005: Find My Family
The app shall let the child help a baby animal find its parent through a simple visual choice of no more than three total parent candidates, including the correct answer.

**Acceptance criteria**
- The baby and candidate parent animals are visually distinguishable.
- The interaction uses a small number of choices appropriate to the selected age/content band, with no more than three total parent-choice candidates in a round, including the one correct answer.
- Feedback is positive and supportive.
- The child can repeat or exit.

### FR-006: Magic Garden
The app shall provide a simple cause-and-effect exploration, such as watering a plant and seeing it grow or bloom.

**Acceptance criteria**
- The child can trigger the action through a simple tap.
- The visual result is clear and understandable.
- The activity can be repeated.
- Narration uses short contextual words or phrases.

### FR-007: Audio and narration
The app shall provide bundled offline narration, animal sounds, and interaction effects using approved recorded human Vietnamese voice assets.

**Acceptance criteria**
- Audio settings include a sound master switch and a narration on/off control; no separate volume slider or background music/playback is required for MVP.
- Narration can be replayed.
- App handles interruption, pause, and resume without stuck audio.
- Audio assets are mapped to content entries and have a fallback for missing assets during development.

### FR-008: Positive feedback and hinting
The app shall respond to child actions with friendly feedback and optional hints.

**Acceptance criteria**
- No punitive error state, countdown, leaderboard, or streak.
- Hints are short, supportive, and not continuously intrusive.
- Curiosity actions such as tapping an object still produce useful feedback.
- Feedback does not rely on reading.

### FR-009: Offline operation
Core MVP activities shall function without a network connection.

**Acceptance criteria**
- Home, all five games, bundled audio, and local settings load offline.
- MVP does not require login or remote content fetch.
- No network permission is requested unless an approved requirement is added.

### FR-010: Local settings and progress
The app shall store minimal caregiver settings and basic activity history locally.

**Acceptance criteria**
- Settings persist across app restart.
- Progress is a simple descriptive activity history (e.g., activity opened or played), not a developmental score or content/skill map.
- Data can be reset through a caregiver-accessible control.
- The storage package and data schema follow the technical plan and [data-model.md](./data-model.md).

### FR-011: Parent area
The app shall provide a caregiver-only area for basic settings and session controls.

**Acceptance criteria**
- Entry uses a three-second press-and-hold followed by a second-tap confirmation; the gate is not easily triggered accidentally by a toddler.
- Caregiver can configure sound and a session-duration reminder/control.
- When the configured session duration ends, the app shows a gentle reminder and offers the caregiver a stop option at a natural stopping point.
- Child-facing play remains simple and free from settings clutter.

### FR-012: Responsive Android UX
The app shall support Android 10 or newer on both phones and tablets using portrait layouts.

**Acceptance criteria**
- MVP target devices include Android 10 (API 29) or newer ARM64/arm64-v8a phones and tablets with a minimum target memory profile of 3 GB RAM. Phone QA includes portrait profiles with at least 720 pixels on the shorter display dimension; tablet QA uses a recorded portrait emulator or physical-device profile.
- Touch targets, text/audio cues, and scene layout are usable on target sizes.
- No important control is clipped or hidden.
- App uses portrait orientation for the MVP and does not require landscape-specific layouts.
- Performance evidence is recorded on the approved phone/tablet profiles using the measurement procedure in the technical plan. Device details and measurable launch, interaction, memory, and audio thresholds must be recorded before performance sign-off; no benchmark result is implied by this requirement.

### FR-013: Lifecycle and safe exit
The app shall handle pause, resume, interruption, and exit reliably.

**Acceptance criteria**
- Audio is paused or handled appropriately when app loses foreground focus.
- Returning to the app does not corrupt activity state.
- Child can exit or return home without being forced to complete a game.
- No critical state is lost unexpectedly.

## 8. Non-Functional Requirements

- **Performance:** interactions should feel immediate; target device performance budgets will be defined in the plan.
- **Reliability:** no crashes or dead-end navigation in core MVP flows.
- **Accessibility:** large targets, clear contrast, simple language, and controllable audio.
- **Privacy:** minimal local data; no external tracking or unnecessary permissions.
- **Maintainability:** game features and shared services are modular and testable.
- **Localization:** MVP content is Vietnamese; strings and narration mapping should be organized to support future localization.
- **Content quality:** images, sounds, and narration must be age-appropriate, consistent, and reviewed before release.

## 9. Content Model (Initial Proposal)

The MVP uses the typed content, relationship, game-configuration, asset, and validation contract in [data-model.md](./data-model.md). The approved mascot direction is Mầm, a small light-green sprout character with a rounded body, large clear eyes, short limbs, and simple readable expressions; the final production artwork remains subject to review. Narration is approved as recorded human female Vietnamese voice with clear standard pronunciation and warm, calm, moderately slow delivery; recordings remain a production activity. The approved initial animal roster is the ten animals listed in [data-model.md](./data-model.md); associated food and parent relationships must be explicitly authored and validated rather than invented by the implementation agent.

## 10. Testing and Validation

- Unit tests: matching rules, relationship data, activity configuration, progress behavior.
- Widget tests: navigation, child-facing controls, parent gate, settings.
- Integration/device tests: offline launch, audio playback, interruption/resume, persistence, responsive layout.
- Manual caregiver review: clarity of spoken prompts, feedback tone, touch target size, stimulation level, and ease of exit.
- Supervised usability review with children should be planned and conducted by caregivers; observations must be treated as qualitative product feedback, not clinical evidence.

## 11. MVP Release Acceptance

MVP is acceptable for a supervised test release when:
- All five mini-games are present and usable.
- Core experience is offline.
- No ads, tracking, child-facing purchase flows, or AI dialogue are present.
- Child can understand primary actions through visuals and short narration.
- Feedback is supportive and no activity has a punitive failure state.
- Parent settings and basic local progress work.
- Automated tests pass for critical logic and flows.
- App builds and runs on agreed Android test devices.
- Content and UX have completed caregiver review.
- Known limitations and open issues are documented.

## 12. Assumptions

- Flutter is the selected app framework.
- Codex is the coding agent used to implement repository tasks.
- Spec Kit is used to manage specification-driven development.
- MVP uses local bundled content and no backend.
- The app is used with adult supervision.
- The first world is Wonder Garden and the five games listed above.

## 13. Open Questions

The technical plan resolves the implementation choices for Flutter widgets, notifier-based state, local preferences/history persistence, the shared audio package/facade, session lifecycle, gate behavior, typed content rules, validation approach, mascot direction, narration format/voice direction, initial animal roster, and Android QA target tier. Remaining delivery gates are production and review activities: final Mầm artwork approval; recording, quality-check, and approval of narration/audio; explicit approval of food and parent relationship entries; exact QA device/emulator profile capture; and agreement of measurable performance thresholds before sign-off.

## 14. Dependencies

- Product concept review and Constitution approval.
- Finalized asset and narration workflow.
- Technical plan and package decisions.
- Android test device/emulator definition.
- Caregiver content and UX review.

## 15. Change Control

Any scope change must update this spec, the task list, and project status. If a change conflicts with the Constitution or adds sensitive data, network access, AI, microphone, or camera use, it requires explicit review before implementation.
