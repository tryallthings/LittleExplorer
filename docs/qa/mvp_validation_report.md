# MVP validation report

Current validation:

- `flutter analyze`: completes with informational Flutter Material deprecation notices; no analyzer errors.
- `flutter test`: 24 unit/widget tests passed.
- `dart run tool/validate_content.dart --mode=development`: passed.
- `dart run tool/validate_content.dart --mode=release`: intentionally fails while development placeholders remain.
- `flutter test integration_test`: attempted; blocked because no supported Android device/emulator is connected in this execution context.

Known limitations: production artwork, recorded narration, animal media, and relationship approvals remain pending; device/performance and release validation are not signed off.
