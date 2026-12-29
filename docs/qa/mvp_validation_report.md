# MVP validation report

Current validation:

- `flutter analyze`: completes with informational Flutter Material deprecation notices; no analyzer errors.
- `flutter test`: 22 unit/widget tests passed.
- `dart run tool/validate_content.dart --mode=development`: passed.
- `dart run tool/validate_content.dart --mode=release`: intentionally fails while development placeholders remain.
- `flutter test integration_test`: requires a connected Android device/emulator and has not been claimed here.

Known limitations: production artwork, recorded narration, animal media, and relationship approvals remain pending; device/performance and release validation are not signed off.
