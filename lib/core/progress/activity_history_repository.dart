import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'progress_models.dart';

class ActivityHistoryRepository {
  ActivityHistoryRepository(this.preferences);
  final SharedPreferences preferences;
  static const key = 'activity_history';
  Future<void> recordOpened(String activityId, {DateTime? now}) => add(
    ActivityHistoryEntry(
      activityId: activityId,
      openedAt: now ?? DateTime.now(),
    ),
  );
  Future<void> recordPlayed(String activityId) => markPlayed(activityId);
  List<ActivityHistoryEntry> load() {
    try {
      final value = jsonDecode(preferences.getString(key) ?? '[]');
      if (value is! List) return [];
      return [
        for (final item in value)
          if (item is Map)
            ActivityHistoryEntry.fromJson(Map<String, dynamic>.from(item)),
      ];
    } catch (_) {
      return [];
    }
  }

  Future<void> add(ActivityHistoryEntry entry) async {
    final entries = [...load(), entry];
    await _save(
      entries.length > 100 ? entries.sublist(entries.length - 100) : entries,
    );
  }

  Future<void> markPlayed(String activityId) async {
    final entries = load();
    final index = entries.lastIndexWhere(
      (entry) => entry.activityId == activityId,
    );
    if (index >= 0) {
      entries[index] = entries[index].copyWith(played: true);
      await _save(entries);
    }
  }

  Future<void> reset() => preferences.remove(key);
  Future<void> _save(List<ActivityHistoryEntry> entries) =>
      preferences.setString(
        key,
        jsonEncode([for (final entry in entries) entry.toJson()]),
      );
}
