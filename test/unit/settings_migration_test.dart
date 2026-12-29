import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:little_explorer/core/progress/settings_repository.dart';

void main() {
  test(
    'unknown settings schema uses safe defaults and preserves raw data',
    () async {
      SharedPreferences.setMockInitialValues({
        'caregiver_settings': '{"schemaVersion":99,"soundEnabled":false}',
      });
      final p = await SharedPreferences.getInstance();
      final r = SettingsRepository(p);
      expect(r.load().soundEnabled, isTrue);
      expect(r.raw, contains('schemaVersion'));
    },
  );
}
