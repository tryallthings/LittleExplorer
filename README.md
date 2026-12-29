# Little Explorer

Little Explorer is an offline-first Flutter Android app for supervised Vietnamese toddler play. The MVP is built around the Wonder Garden and five gentle activities:

- Animal Discovery
- Find the Match
- Feed the Friends
- Find My Family
- Magic Garden

The project follows the specification in [`specs/001-mvp/`](specs/001-mvp/). It intentionally excludes accounts, network content, analytics, ads, purchases, multiplayer, AI runtime features, and speech scoring.

## Development environment

- Flutter 3.50.4, stable channel
- Dart 3.14.4
- Android SDK 36.0.0
- Android API 29+ minimum target
- Portrait-only Android layout

On Windows PowerShell, make sure Flutter is available in the current session:

```powershell
$env:Path = "C:\flutter\bin;$env:Path"
```

Verify the toolchain:

```powershell
flutter --version
dart --version
flutter doctor -v
```

The Android toolchain and licenses must be available. Windows desktop C++ tooling is not required for the Android target.

## Run and test

From the repository root:

```powershell
flutter pub get
flutter analyze
flutter test
flutter run
```

The current automated smoke test verifies that the home screen exposes all five activity entry points. Device and emulator validation scenarios are documented in [`specs/001-mvp/quickstart.md`](specs/001-mvp/quickstart.md).

## Project structure

```text
android/                 Android project and portrait configuration
assets/game_data/        Bundled content manifest and schema metadata
lib/app/                 App bootstrap, routing, and lifecycle integration
lib/core/                Content, progress, audio, and session foundations
lib/features/            Home and caregiver areas
lib/games/               Mini-game screens
lib/shared/              Reusable accessible widgets
specs/001-mvp/           Product specification, plan, data model, and tasks
test/                    Unit and widget tests
```

## Content and safety notes

Content is bundled locally and is designed to work without network access. Development media references are explicitly marked as placeholders in `assets/game_data/content_manifest.json`; they are not final production artwork or approved recordings. Release validation must reject unresolved placeholders and require product-owner approval for the final mascot, animal media, narration, and relationship entries.

The app is designed for caregiver-supervised use. History is descriptive rather than diagnostic, and the parent area is an accidental-access barrier rather than strong authentication.
