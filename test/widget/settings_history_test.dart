import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:little_explorer/core/progress/settings_repository.dart';
import 'package:little_explorer/core/progress/progress_models.dart';
import 'package:little_explorer/core/progress/activity_history_repository.dart';

void main() {
  testWidgets('caregiver settings persist only valid changes', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final p = await SharedPreferences.getInstance();
    final r = SettingsRepository(p);
    await r.save(const CaregiverSettings(soundEnabled: false));
    expect(r.load().soundEnabled, isFalse);
  });

  testWidgets('settings toggles and duration changes persist', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final p = await SharedPreferences.getInstance();
    final r = SettingsRepository(p);
    await r.save(
      const CaregiverSettings(
        soundEnabled: false,
        narrationEnabled: false,
        sessionDurationMinutes: 10,
        sessionReminderEnabled: false,
      ),
    );
    final loaded = r.load();
    expect(loaded.soundEnabled, isFalse);
    expect(loaded.narrationEnabled, isFalse);
    expect(loaded.sessionDurationMinutes, 10);
    expect(loaded.sessionReminderEnabled, isFalse);
  });

  testWidgets('history reset removes descriptive entries', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final p = await SharedPreferences.getInstance();
    final r = ActivityHistoryRepository(p);
    await r.recordOpened('game', now: DateTime(2026, 1, 1));
    await r.recordPlayed('game');
    expect(r.load().single.played, isTrue);
    await r.reset();
    expect(r.load(), isEmpty);
  });

  testWidgets('malformed history uses safe defaults without throwing', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({'activity_history': '{bad'});
    final p = await SharedPreferences.getInstance();
    expect(ActivityHistoryRepository(p).load(), isEmpty);
  });
}
