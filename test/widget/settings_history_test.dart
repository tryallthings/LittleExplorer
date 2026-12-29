import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:little_explorer/core/progress/settings_repository.dart';
import 'package:little_explorer/core/progress/progress_models.dart';

void main() {
  testWidgets('caregiver settings persist only valid changes', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final p = await SharedPreferences.getInstance();
    final r = SettingsRepository(p);
    await r.save(const CaregiverSettings(soundEnabled: false));
    expect(r.load().soundEnabled, isFalse);
  });
}
