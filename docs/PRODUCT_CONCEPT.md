# Little Explorer — Product Concept

**Version:** Draft 0.1  
**Date:** 2026-12-29  
**Platform:** Android  
**Framework:** Flutter  
**AI coding agent:** Codex  
**Development approach:** Spec-Driven Development with GitHub Spec Kit

## 1. Product vision

Little Explorer is an interactive educational app for children aged approximately 18–36 months. It presents a friendly animated world where children learn by touching, listening, observing, exploring, and solving simple situations.

The app aims to encourage:
- Early language: familiar words, listening comprehension, animal sounds, actions, and opportunities to imitate speech.
- Early thinking: matching, noticing similarities, simple classification, cause and effect, and basic spatial relationships.
- Exploration: animals, nature, household objects, food, vehicles, and everyday routines.
- Parent-child interaction: prompts and activities that help caregivers extend screen activities into real-world play.

This is an educational play experience, not a digital worksheet or a passive video app. It is not intended to diagnose, treat, or guarantee developmental outcomes.

## 2. Product principles

1. **Play to learn:** learning is embedded in playful exploration.
2. **Explore before testing:** avoid quiz-like pressure and rigid right/wrong scoring.
3. **Age-appropriate interaction:** large targets, short spoken prompts, simple touch actions, and forgiving drag interactions.
4. **Positive feedback:** acknowledge curiosity and effort; no failure screens, countdowns, or punitive feedback.
5. **Language-rich experience:** use clear, natural Vietnamese narration and repeatable vocabulary in context.
6. **Safe by design:** no ads, external tracking, social features, or child-directed purchases in MVP.
7. **Parent-assisted use:** support caregiver participation and sensible screen-time boundaries.
8. **Offline-first:** core play should work without a network connection.
9. **Modular and testable:** each game is an independent feature using shared interaction, audio, animation, and progress services.
10. **Evidence-aware content:** educational claims and activities should be reviewed for age appropriateness; avoid overstating developmental benefits.

## 3. Target users

- Primary: children aged 18–36 months, with significant variation in abilities.
- Secondary: parents and caregivers who configure the experience, supervise play, and use activity suggestions.

Age bands may guide content presentation, but the app should not assume all children of the same age have the same language or motor skills.

## 4. Core experience

The child enters a friendly animated world and explores a small number of interactive locations. A recurring mascot introduces simple situations and responds warmly to the child's actions.

Core loop:
1. Notice an inviting scene or object.
2. Hear a short prompt or freely tap to explore.
3. Perform one simple action.
4. Receive immediate visual, audio, and character feedback.
5. Hear a relevant word or short phrase in context.
6. Continue exploring or end the activity naturally.

No activity should require reading, precise motor control, or long multi-step instructions.

## 5. World concept

The long-term world may include:
- **Wonder Garden:** animals, plants, colors, sounds, and discovery.
- **Happy Farm:** farm animals, food, matching, and caring routines.
- **Ocean World:** sea creatures, habitats, and visual discovery.
- **Forest Adventure:** searching, noticing features, and simple relationships.
- **Little Home:** familiar objects and everyday routines.
- **Busy Town:** vehicles, destinations, and spatial concepts.

### MVP world: Wonder Garden

The first release focuses on one polished garden environment, mascot Mầm, exactly the ten approved animals, and a small collection of associated objects. Additional worlds are deferred until the MVP is tested.

## 6. MVP mini-games

Initial target: five short activities.

1. **Animal Discovery:** tap animals to hear their names, sounds, and short descriptions.
2. **Find the Match:** find two identical or closely related images.
3. **Feed the Friends:** choose a familiar food for an animal; show a clear playful consequence.
4. **Find My Family:** help a baby animal find its parent.
5. **Magic Garden:** water a plant and observe a simple visual transformation.

Each activity should:
- Have one clear learning intention and one primary interaction.
- Provide spoken instructions and contextual vocabulary.
- Give immediate, friendly feedback.
- Allow repeated exploration and easy exit.
- Avoid failure states, timers, streaks, and competitive scoring.
- Be configurable and reusable where practical.

## 7. Language design

Use natural, clear Vietnamese narration. Keep prompts short and concrete. Repeat important words in meaningful contexts, such as:
- Object: “Con mèo.”
- Sound: “Mèo kêu meo meo.”
- Action: “Mèo đang ngủ.”
- Simple request: “Bé tìm con mèo nhé.”

Optional speech recognition or pronunciation assessment is out of scope for MVP. Children should never need to speak clearly to pass an activity.

## 8. Interaction and UX

- Android phone and tablet support; responsive layouts.
- Large touch targets and uncluttered scenes.
- Spoken prompts instead of text-heavy instructions.
- Short animations and sounds, with controls to mute or reduce stimulation.
- No forced progression; children can revisit activities.
- Gentle hinting if a child is inactive or repeatedly explores without completing the task.
- Parent-only settings protected from accidental child access using a simple adult gate.
- Clear session exit and caregiver-controlled play duration.

## 9. Parent area

MVP parent area:
- Set sound and narration preferences.
- Set a session reminder or play-duration limit.
- View locally stored activities played and basic progress.
- See suggestions for a related offline activity, such as finding real fruit or naming animals in a book.

Avoid presenting progress as a developmental diagnosis or ranking.

## 10. MVP technical direction

- **Platform:** Android.
- **UI framework:** Flutter.
- **Game rendering:** use Flutter widgets for simple touch-based scenes; evaluate Flame only where game-loop, sprite, or collision features materially help.
- **State management:** choose and document one approach during technical planning; avoid unnecessary complexity.
- **Persistence:** local storage for settings and simple progress; select a suitable package during planning.
- **Content:** structured local game data separated from game logic.
- **Audio:** bundled offline narration, animal sounds, and effects.
- **Backend:** none in MVP.
- **AI runtime:** none in the child-facing app in MVP. Codex is the development agent, not an in-app feature.
- **Testing:** unit tests for rules/data, widget tests for UI and interactions, and device testing for touch, audio, lifecycle, and performance.

## 11. Suggested modular structure

```text
lib/
  app/                 # app bootstrap, navigation, theme
  core/
    audio/             # audio playback and settings
    interaction/       # shared touch and drag helpers
    progress/          # local progress interfaces
    accessibility/     # settings and interaction support
  features/
    home/
    exploration/
    parent_area/
    settings/
  games/
    animal_discovery/
    find_match/
    feed_friends/
    find_family/
    magic_garden/
  shared/
    models/
    widgets/
    services/
assets/
  images/
  animations/
  audio/
  game_data/
test/
```

This is a proposal, not a mandatory final structure. Confirm architecture and packages in the Spec Kit plan before implementation.

## 12. MVP acceptance principles

The MVP is ready for supervised family testing when:
- A child can enter an activity and understand the main interaction through visuals and spoken guidance.
- Core activities work offline.
- The app has no ads, external tracking, or child-facing purchase flow.
- Interactions are forgiving and do not produce failure or punishment states.
- Audio can be controlled and does not overlap confusingly.
- The app handles pause, resume, interruptions, and exit safely.
- Basic progress and settings persist locally.
- Automated tests cover important game rules and navigation.
- A build runs on the agreed Android test devices.
- Caregivers can control session length and access settings.
- Content and UX have been reviewed by an adult for age appropriateness before child testing.

## 13. Out of scope for MVP

- AI conversation with the child.
- Speech recognition or pronunciation scoring.
- Accounts, cloud sync, multiplayer, social sharing.
- Subscription, ads, or in-app purchases.
- Multiple complete worlds.
- Complex rewards, streaks, leaderboards, or competitive scoring.
- Claims of measurable developmental improvement without suitable evaluation.

## 14. Development workflow

Use GitHub Spec Kit to move from product concept to feature specifications, technical plan, tasks, and implementation. Codex is the coding agent responsible for executing tasks against the checked-in project documents.

Suggested sequence:
1. Review this concept and approve MVP boundaries.
2. Create project Constitution.
3. Specify the MVP and clarify open decisions.
4. Create technical plan and validate Flutter/Android architecture.
5. Break work into small tasks with acceptance criteria.
6. Implement foundation and one vertical-slice mini-game.
7. Test on a real Android device and review child/caregiver UX.
8. Expand to the remaining mini-games.
9. Conduct supervised usability review and revise.

## 15. Outstanding Production and Validation Work

The following are delivery activities, not undecided product choices:

### Approved decisions

- Mascot: Mầm, a small light-green sprout with the approved toddler-friendly visual direction; final artwork remains subject to review.
- Narration: recorded human female Vietnamese voice with clear standard pronunciation and calm, friendly, moderately slow delivery, bundled for offline use.
- Initial roster: exactly dog, cat, cow, pig, chicken, duck, rabbit, elephant, monkey, and horse.
- Android target: Android 10/API 29+, ARM64, 3 GB RAM minimum target, portrait phone and tablet QA.

### Pending production

- Final Mầm artwork and asset approval.
- Recording, editing, quality checks, and approval of narration audio.
- Production and review of visual, sound, and other bundled media assets.
- Explicit authoring and review of food and parent relationships in the content manifest.

### Pending validation

- Exact representative phone/tablet device or emulator profiles, including recorded OS/API, dimensions/density, and RAM information where available.
- Measurable launch, interaction, memory, and audio thresholds and their QA results.
- Caregiver UX/content review and supervised qualitative usability review.

## 16. Status

This document is a product concept draft. It is not yet a finalized requirements specification, architecture decision record, or implementation plan. Track approvals and work in `tracking/PROJECT_STATUS.md`.
