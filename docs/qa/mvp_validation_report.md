# MVP validation report

Current validation:

- `flutter analyze --no-pub`: completed with no analyzer errors; 52 informational deprecation/style notices remain.
- `flutter test`: 31 unit/widget tests passed.
- `dart run tool/validate_content.dart --mode=development`: passed.
- `dart run tool/validate_content.dart --mode=release`: intentionally fails while development placeholders remain.
- `flutter test integration_test`: attempted; blocked because no supported Android device/emulator is connected. Windows, Chrome, and Edge were detected but are not supported targets for this Android integration project.

Known limitations: production artwork, recorded narration, animal media, and relationship approvals remain pending; the manifest still declares development placeholders; Android device/performance, accessibility, and release validation are not signed off.
