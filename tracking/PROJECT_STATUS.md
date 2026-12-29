# Little Explorer — Project Progress & Status

**Project:** Little Explorer  
**Platform:** Android / Flutter  
**AI coding agent:** Codex  
**Process:** GitHub Spec Kit (Spec-Driven Development)  
**Status date:** 2026-12-29  
**Overall phase:** Technical plan review remediation; implementation not started
**Overall progress:** 0% implementation (planning artifacts only)

## Status legend

- `NOT_STARTED` — not begun
- `IN_PROGRESS` — actively being worked on
- `BLOCKED` — waiting for a decision or dependency
- `REVIEW` — ready for review/approval
- `DONE` — completed and accepted
- `DEFERRED` — intentionally postponed beyond MVP

## Milestone tracker

| ID | Milestone | Status | Owner | Completion evidence / exit criteria |
|---|---|---|---|---|
| M00 | Product concept draft | REVIEW | Product owner + assistant | `docs/PRODUCT_CONCEPT.md` reviewed; MVP boundaries accepted |
| M01 | Spec Kit Constitution | REVIEW | Product owner + Codex | `constitution.md` committed; principles and constraints agreed |
| M02 | MVP specification | REVIEW | Product owner + Codex | User stories, functional requirements, non-functional requirements, acceptance criteria documented |
| M03 | Clarify unresolved requirements | REVIEW | Product owner + Codex | Product and implementation decisions recorded; final production assets, relationships, QA profile, and usability review remain delivery work |
| M04 | Technical plan | REVIEW | Codex | Flutter architecture, packages, navigation, state, persistence, audio/assets, testing and Android target documented |
| M05 | MVP task breakdown | REVIEW | Codex | 55 ordered tasks, dependencies, and test/acceptance criteria prepared; final analysis pending |
| M06 | Flutter project foundation | NOT_STARTED | Codex | Project builds; navigation, theme, asset loading, audio and local settings foundations tested |
| M07 | First vertical slice: Animal Discovery | NOT_STARTED | Codex | One complete scene/game works on Android, offline, with narration, feedback, exit and tests |
| M08 | Remaining four mini-games | NOT_STARTED | Codex | Find the Match, Feed the Friends, Find My Family, Magic Garden implemented and tested |
| M09 | Parent area and local progress | NOT_STARTED | Codex | Adult gate, settings, session controls and basic local history verified |
| M10 | MVP integration and QA | NOT_STARTED | Codex + product owner | Automated tests pass; device checks and content/UX review completed |
| M11 | Supervised usability review | NOT_STARTED | Caregiver/product owner | Adult-supervised feedback collected; issues prioritized and resolved |
| M12 | MVP release candidate | NOT_STARTED | Codex + product owner | Release build, known issues, version notes and acceptance sign-off prepared |

## Spec Kit artifact tracker

| Artifact | Expected location | Status | Notes |
|---|---|---|---|
| Product concept | `docs/PRODUCT_CONCEPT.md` | REVIEW | Draft 0.1 created |
| Constitution | `.specify/memory/constitution.md` | REVIEW | Draft 0.1 created; product-owner approval pending |
| MVP specification | `specs/001-mvp/spec.md` | REVIEW | Draft 0.2; product and technical decisions recorded; implementation not started |
| Clarification notes | `specs/001-mvp/` or project decision log | REVIEW | Product-owner decisions and bounded assumptions recorded |
| Technical plan | `specs/001-mvp/plan.md` | REVIEW | Flutter architecture and dependencies documented; remediation under review |
| Research/decision records | `specs/001-mvp/research.md` or ADRs | REVIEW | Technology and behavioral decisions recorded; product/content decisions remain open |
| Task list | `specs/001-mvp/tasks.md` | REVIEW | Ordered, small, verifiable tasks generated; final analysis pending |
| Test strategy | `specs/001-mvp/` | NOT_STARTED | Unit, widget, integration and device checks |
| Implementation | `lib/`, `assets/`, `test/` | NOT_STARTED | No application code created yet |

## MVP feature tracker

| Feature | Priority | Status | Acceptance summary |
|---|---|---|---|
| App shell, navigation and theme | P0 | NOT_STARTED | Child-friendly home, scene entry, exit and responsive Android UI |
| Audio/narration service | P0 | NOT_STARTED | Offline audio, short prompts, volume/mute and interruption handling |
| Shared interaction/feedback | P0 | NOT_STARTED | Large forgiving touch targets, positive feedback, hinting, no fail state |
| Animal Discovery | P0 | NOT_STARTED | Tap animal; hear name and sound; repeat freely |
| Find the Match | P0 | NOT_STARTED | Simple matching with supportive feedback and replay |
| Feed the Friends | P0 | NOT_STARTED | Select familiar food; visible playful consequence |
| Find My Family | P0 | NOT_STARTED | Match baby animal to parent using visual/spoken cues |
| Magic Garden | P0 | NOT_STARTED | Simple action-result exploration, e.g. water and grow |
| Local settings and progress | P1 | NOT_STARTED | Store settings and basic activity history locally |
| Parent area/adult gate | P1 | NOT_STARTED | Caregiver access to session and content controls |
| Additional worlds | P2 | DEFERRED | Farm, Ocean, Forest, Home, Town after MVP validation |
| Speech recognition | P2 | DEFERRED | Optional future exploration; never a pass requirement |
| AI child-facing dialogue | P2 | DEFERRED | Not in MVP; requires separate safety/privacy review |
| Cloud account/sync | P2 | DEFERRED | Not in MVP |

## Current decisions

- Platform: Android.
- UI framework: Flutter.
- Coding agent: Codex.
- Development workflow: Spec Kit.
- Product direction: interactive exploration, language and early thinking.
- MVP world: Wonder Garden.
- MVP mini-games: five listed in concept.
- Core experience: offline-first; no backend required.
- Target: Android 10+ phones and tablets, portrait-only.
- Technical approach: Flutter widgets, notifier-based state, local preferences/history repository, and a foreground audio coordinator.
- Progress: bounded descriptive activity history only.
- Session timing: foreground-only, transient state, gentle reminder at a natural boundary.
- Child-facing AI: excluded from MVP.
- Ads, tracking, child-facing purchases and competitive scoring: excluded from MVP.

## Open decisions / blockers

| ID | Decision needed | Impact | Status |
|---|---|---|---|
| D01 | Final name and mascot | Branding, assets, narration | RESOLVED: mascot direction approved as Mầm, a light-green sprout; final artwork review remains pending |
| D02 | Minimum Android version and device range | Build config and QA | RESOLVED: Android 10/API 29+, ARM64/arm64-v8a, 3 GB RAM target, portrait phone/tablet profiles; exact QA profile and thresholds remain to record |
| D03 | Flutter-only scenes vs selective Flame use | Rendering and architecture | RESOLVED: Flutter widgets for MVP; Flame excluded |
| D04 | State management and persistence packages | Technical plan | RESOLVED: notifier-based state and shared_preferences behind repositories |
| D05 | Art style and asset workflow | Visual consistency and production effort | RESOLVED: Mầm visual direction approved; final art and recording/approval workflow remain delivery work |
| D06 | Recorded narration vs TTS | Audio quality, size and localization | RESOLVED: recorded human female Vietnamese voice; recording, QC, and approval remain delivery work |
| D07 | Parent session control approach | UX and implementation | RESOLVED: foreground-only timer, gentle reminder, natural boundary stop |
| D08 | Progress model | Data design and parent view | RESOLVED: bounded descriptive activity history |
| D09 | Child usability review method | Validation and release confidence | OPEN: supervised qualitative caregiver-led review still required |
| D10 | Initial animal content roster | Content, relationships, and assets | RESOLVED: ten approved animals; food/parent relationships and media must be explicit and validated |

## Next actions

1. Review and approve the Constitution, specification, and remediated technical plan.
2. Produce and review Mầm artwork, recorded narration, animal media, and explicitly authored food/parent relationships; capture QA profiles and measurable performance thresholds.
3. Generate the MVP task breakdown after plan approval.
4. Implement the first vertical slice: Animal Discovery.
8. Update this tracker after each milestone; record links/commits, test results, and blockers.

## Update log

| Date | Update |
|---|---|
| 2026-12-29 | Initial concept and progress tracker created. No implementation started. |\n| 2026-12-29 | Draft Constitution and MVP Specification created; both awaiting review. Implementation still not started. |
