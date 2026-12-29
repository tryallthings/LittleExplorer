# Little Explorer MVP Validation Guide

This guide validates the planned MVP after the Flutter scaffold and implementation exist. It intentionally contains no application code.

## Prerequisites

- Flutter stable installed and the exact project SDK version accepted by the repository.
- Android SDK and an Android 10 (API 29)+ ARM64/arm64-v8a emulator or physical device with a minimum 3 GB RAM target profile.
- At least one representative Android phone profile with at least 720 pixels on the shorter portrait display dimension and one portrait tablet profile; record exact model/emulator, OS/API, dimensions/density, RAM profile where available, build, and results before release QA.
- Marked development content/audio placeholders or approved assets available under the project asset directories.

Release-only prerequisite: final Mầm artwork, required images, recorded human Vietnamese narration, sounds, and game data must be approved and contain no required placeholders. This is a release gate, not a bootstrap prerequisite; this guide does not claim those assets already exist.

## Static checks

From the repository root:

```text
flutter pub get
flutter analyze
flutter test
```

Planned validator entry point (not implemented yet):

```text
dart run tool/validate_content.dart --mode development
dart run tool/validate_content.dart --mode release
```

The validator should also be invoked by the automated test suite. These commands are planned validation commands, not claims that the scaffold or validator currently exists. After implementation, `flutter test integration_test` will run device scenarios using Flutter's conventional `integration_test/` directory.

Expected result after implementation: dependencies resolve, analysis has no new errors, unit/widget tests pass, malformed JSON and invalid content fixtures fail for the expected reason, and accessibility guideline tests pass for child-facing controls. No result is considered evidence of performance sign-off until the approved device profiles and measurable thresholds are recorded.

Content validation fixtures must cover duplicate IDs, invalid/dangling relationships, missing image/narration/sound/game-data assets, invalid game configuration, and malformed bundled JSON. Placeholder media may pass development fixtures only when explicitly marked; release validation must reject it.

Game-rule fixtures must also prove that the manifest contains exactly the approved ten-animal roster, that Find the Match shows one prompt and exactly one matching selectable answer among unique choices while excluding same-key distractors, Feed the Friends has exactly one valid food among at least two choices for that configured round (even if the global graph has other food relationships), and Find My Family has exactly one valid parent among 2–3 total candidates for that configured round, including a smaller age-appropriate set when used (even if the global graph has other parent relationships). Animal Discovery and Magic Garden fixtures must validate their required animal IDs and garden-transform relationships.

## Offline launch scenario

1. Build and install the debug app while connected; development placeholders are allowed when explicitly marked in `content_manifest.json`.
2. Disable Wi-Fi and mobile data, or use an emulator with networking disabled.
3. Launch the app from a clean start.
4. Open the home scene and each of the five activities.

Expected result: the home scene, game data, images, narration, sounds, settings, and exit controls work without a login, network request, or network permission. Missing assets are caught by validation rather than causing a crash.

## Child-flow scenarios

For each game, verify:

- The main action is discoverable from visuals and short Vietnamese narration without reading.
- The primary hit target is forgiving and at least 48x48 logical pixels.
- Repeated taps and unexpected choices receive useful, non-punitive feedback.
- Narration and effects do not overlap confusingly.
- The activity can repeat and can return home immediately.

Specific checks:

- Animal Discovery: tapping each included animal replays its name and relevant sound.
- Find the Match: matching and non-matching choices both provide gentle feedback and can be retried.
- Feed the Friends: selected and unexpected food choices never create a failure screen.
- Find My Family: the baby/parent relationship is understandable and repeatable.
- Magic Garden: the action creates a clear repeatable transformation.

## Caregiver controls

1. From child-facing play, verify ordinary taps cannot open the parent area.
2. Complete the three-second press-and-hold followed by the second-tap confirmation.
3. Change sound/narration settings and a session duration.
4. Reach the duration boundary during an activity.
5. Use the reminder's caregiver stop option at the natural boundary.
6. Visit Home, open a different game, and verify the same Session timer/reminder state continues.
7. Open activity history and reset it.
8. Restart the app and verify settings persist and reset data remains reset.

For session edge cases, verify game A → Home → game B preserves cumulative foreground time and reminder state, no reminder when no duration is configured, one reminder maximum per session, background time excluded, cold start creates a fresh transient session, a caregiver stop request ends the current Session at the current or next safe boundary and causes the next child-facing game to start a new Session, and a duration change during an active Session takes effect only on the next Session.

For parent-gate edge cases, verify early release, movement outside the hold target, ordinary child taps, backgrounding during hold, confirmation success, and confirmation timeout all reset to `idle` without entering the parent area.

Expected result: parent controls are isolated, settings persist locally, history is descriptive only, the reminder is gentle, and stopping never leaves a dead-end screen.

## Lifecycle and audio

1. Start narration, background the app, lock/unlock the device, and return.
2. Interrupt playback with a system interruption where available.
3. Replay the same prompt and tap rapidly; verify the current narration is replaced rather than overlapped.
4. Request a short effect during narration; verify the effect is dropped and never overlaps narration.
5. Toggle sound and narration independently, then navigate away during playback.
6. Verify invalid audio fixtures use the development fallback and fail release validation.
7. Rotation is not required to change layout because MVP is portrait-only; verify the portrait scene remains usable on phone and tablet profiles.

Expected result: audio pauses/stops according to the coordinator policy, no stale clip resumes after navigation or lifecycle changes, no stuck player or confusing overlap remains, and the activity resumes with coherent transient state and intact local history.

## Persistence validation

- Append 101 history entries and verify only the most recent 100 remain.
- Reset history through the parent area and verify it is empty after restart.
- Load an older supported settings schema and verify migration preserves valid settings.
- Load an unknown or malformed settings schema and verify safe defaults without silently importing unrelated data.

## Accessibility and caregiver review

- Run Flutter accessibility guideline tests.
- Run Android Accessibility Scanner and inspect representative screens with TalkBack.
- Verify labels, focus order, contrast, target sizes, large display/text scaling, mute behavior, and color-independent feedback.
- Conduct adult review of prompt clarity, stimulation level, ease of exit, and age appropriateness.

## Release evidence

Record the Flutter/Android versions, ARM64/API level, device/emulator model, portrait dimensions/density, RAM profile where available, measurable launch/interaction/memory/audio thresholds and results, `flutter analyze` output, `flutter test` output, offline test result, audio/lifecycle result, accessibility review notes, asset approval status, and known limitations before calling the MVP ready for supervised family testing.
