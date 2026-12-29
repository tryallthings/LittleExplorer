import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:little_explorer/core/progress/activity_history_repository.dart';
import 'package:little_explorer/core/progress/progress_models.dart';

void main() {
  test('history keeps the newest 100 entries', () async {
    SharedPreferences.setMockInitialValues({});
    final p = await SharedPreferences.getInstance();
    final r = ActivityHistoryRepository(p);
    for (var i = 0; i < 101; i++) {
      await r.add(
        ActivityHistoryEntry(
          activityId: '$i',
          openedAt: DateTime(2026, 1, 1).add(Duration(minutes: i)),
        ),
      );
    }
    expect(r.load(), hasLength(100));
    expect(r.load().first.activityId, '1');
  });
}
