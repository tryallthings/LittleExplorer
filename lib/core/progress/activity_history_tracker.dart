import 'package:shared_preferences/shared_preferences.dart';

import 'activity_history_repository.dart';

class ActivityHistoryTracker {
  ActivityHistoryTracker(this.activityId);
  final String activityId;
  ActivityHistoryRepository? _repository;
  Future<void> open() async {
    final preferences = await SharedPreferences.getInstance();
    _repository = ActivityHistoryRepository(preferences);
    await _repository!.recordOpened(activityId);
  }

  Future<void> markPlayed() =>
      _repository?.recordPlayed(activityId) ?? Future.value();
}
