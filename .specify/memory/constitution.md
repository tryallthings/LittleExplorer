# Little Explorer — Project Constitution

**Version:** Draft 0.3  
**Date:** 2026-12-29  
**Status:** Proposed; requires product-owner review  
**Platform:** Android / Flutter  
**AI coding agent:** Codex

## Purpose

This Constitution defines the product, engineering, educational, and safety principles that all Little Explorer features and implementation work must follow. It is intended to be checked into the repository and used as a persistent source of project constraints by Spec Kit and Codex.

## Principles

### I. Child-Centered, Age-Appropriate Design

The primary audience is children approximately 18–36 months old. Interactions must account for wide variation in language, attention, sensory preferences, and fine-motor abilities.

- Prefer one clear action at a time.
- Use large, forgiving touch targets and simple visual scenes.
- Instructions must be short, concrete, and supported by visual context and narration.
- Do not require reading, precise dragging, rapid responses, or long-term memory to progress.
- Activities must allow interruption, replay, and natural exit.

### II. Playful Exploration, Not Assessment Pressure

The app is a playful learning environment, not a test or performance-ranking system.

- No failure screens, countdowns, streaks, leaderboards, punitive feedback, or shame.
- Incorrect or unexpected actions receive gentle, helpful responses.
- Reward curiosity and exploration, not only task completion.
- Avoid manipulative retention mechanics and forced progression.

### III. Language-Rich, Contextual Learning

Language is integrated into meaningful interactions.

- Use clear, natural, age-appropriate Vietnamese in MVP.
- Introduce words through objects, actions, sounds, and simple relationships.
- Repeat important words naturally without overwhelming narration.
- Encourage listening and optional imitation; never require speech to pass a game.
- Do not claim the app guarantees speech, cognitive, or developmental outcomes.

### IV. Safe and Privacy-Conscious by Default

MVP must be safe for supervised use by young children.

- No ads, child-facing purchases, social networking, external tracking, or unnecessary data collection.
- Core content and play must work offline.
- Store only the minimum local settings and progress needed for the experience.
- No camera, microphone, location, or network permission without an approved feature requirement and privacy review.
- Any future AI dialogue, speech recognition, cloud sync, or analytics requires a separate safety, privacy, and product review.

### V. Positive, Calm, and Accessible Feedback

- Provide clear feedback through visuals, narration, and sound.
- Avoid excessive flashing, abrupt loud sounds, overstimulating effects, or unnecessary sensory clutter.
- Provide sound controls and respect mute/volume settings.
- Do not overlap narration in a way that makes instructions unintelligible.
- Use animation to communicate state and delight, not to distract from the learning task.

### VI. Modular, Maintainable Flutter Architecture

- Use Flutter for the Android application.
- Keep features modular and mini-games independently testable.
- Reuse shared systems for audio, interaction, feedback, content data, navigation, and progress.
- Separate content/configuration from game logic where practical.
- Avoid introducing Flame or other packages unless the technical plan demonstrates a clear benefit.
- Avoid premature backend, plugin, or architectural complexity.

### VII. Spec-Driven Implementation

- Product requirements, technical decisions, tasks, and acceptance criteria must be documented.
- Codex must implement approved tasks against the current spec and plan.
- Do not silently expand MVP scope or change agreed behavior.
- When requirements conflict or are unclear, record the question and request clarification or document a bounded assumption.
- Keep specs, task status, tests, and implementation aligned.

### VIII. Quality and Verifiability

- Every feature must have observable acceptance criteria.
- Add automated tests for important rules, data behavior, and navigation where feasible.
- Verify UI and touch interactions on Android devices or emulators.
- Test audio, app lifecycle, offline behavior, persistence, and safe exit.
- Do not mark work complete without evidence such as test results, build results, or review notes.

### IX. Caregiver Partnership

- The experience is designed for caregiver-supervised use and should encourage conversation and offline follow-up.
- Parent controls must be separated from child-facing play and protected from accidental access.
- Progress information is descriptive, not diagnostic or comparative.
- Provide reasonable session controls and natural stopping points.

## MVP Scope Guardrails

MVP includes:
- One world: Wonder Garden.
- One recurring mascot: Mầm, a small light-green sprout with a rounded body, large clear eyes, short limbs, and simple readable expressions; final production artwork remains subject to review.
- Exactly ten familiar animals from the approved roster in `specs/001-mvp/data-model.md`, plus a small set of related objects.
- Five mini-games: Animal Discovery, Find the Match, Feed the Friends, Find My Family, Magic Garden.
- Vietnamese narration and bundled audio.
- Offline-first operation.
- Basic local settings and progress, subject to specification and planning.

MVP excludes:
- AI dialogue with children.
- Speech recognition or pronunciation scoring.
- Accounts, cloud sync, multiplayer, social features.
- Ads, subscriptions, and in-app purchases.
- Multiple complete worlds.
- Complex reward systems or competitive scoring.

## Governance and Change Control

- This document is a draft until reviewed and approved by the product owner.
- Any change to a principle or MVP guardrail must be recorded with rationale.
- Feature specifications may refine implementation details but may not override this Constitution without an explicit amendment.
- Codex should flag conflicts and ask for direction rather than inventing policy.

## Amendment Log

| Version | Date | Change |
|---|---|---|
| Draft 0.1 | 2026-12-29 | Initial principles and MVP guardrails drafted |
| Draft 0.2 | 2026-12-29 | Terminology amendment: standardized the coding-agent name to Codex; product, engineering, safety, and governance principles unchanged |
| Draft 0.3 | 2026-12-29 | Consistency correction: recorded the approved Mầm direction and exact ten-animal roster in the MVP scope guardrails; final artwork remains subject to review |
