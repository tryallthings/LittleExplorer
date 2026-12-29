import 'package:flutter/foundation.dart';

enum ReminderState { notDue, pendingBoundary, shown }

class SessionController extends ChangeNotifier {
  DateTime? startedAt;
  DateTime? foregroundStartedAt;
  Duration activeForegroundDuration = Duration.zero;
  Duration? duration;
  bool reminderShown = false;
  ReminderState reminderState = ReminderState.notDue;
  bool stopRequested = false;
  String? activeActivityId;
  bool get reminderDue =>
      duration != null && elapsed(DateTime.now()) >= duration!;
  Duration elapsed(DateTime now) =>
      activeForegroundDuration +
      (foregroundStartedAt == null
          ? Duration.zero
          : now.difference(foregroundStartedAt!));
  void startActivity(
    String activityId,
    DateTime now, {
    Duration? sessionDuration,
  }) {
    if (startedAt == null || stopRequested) {
      startedAt = now;
      activeForegroundDuration = Duration.zero;
      reminderShown = false;
      reminderState = ReminderState.notDue;
      stopRequested = false;
      duration = sessionDuration;
    }
    activeActivityId = activityId;
    foregroundStartedAt ??= now;
    notifyListeners();
  }

  void pause(DateTime now) {
    if (foregroundStartedAt != null) {
      activeForegroundDuration += now.difference(foregroundStartedAt!);
      foregroundStartedAt = null;
      notifyListeners();
    }
  }

  void resume(DateTime now) {
    foregroundStartedAt ??= now;
    notifyListeners();
  }

  bool tick(DateTime now) {
    if (duration != null && elapsed(now) >= duration! && !reminderShown) {
      reminderShown = true;
      reminderState = ReminderState.shown;
      notifyListeners();
      return true;
    }
    return false;
  }

  void requestStop() {
    stopRequested = true;
    notifyListeners();
  }

  void applySafeBoundary() {
    if (stopRequested) {
      reset();
    }
  }

  void reset() {
    startedAt = null;
    foregroundStartedAt = null;
    activeForegroundDuration = Duration.zero;
    duration = null;
    reminderShown = false;
    reminderState = ReminderState.notDue;
    stopRequested = false;
    activeActivityId = null;
    notifyListeners();
  }
}
