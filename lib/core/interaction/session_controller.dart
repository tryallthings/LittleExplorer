import 'package:flutter/foundation.dart';

class SessionController extends ChangeNotifier {
  DateTime? startedAt; DateTime? foregroundStartedAt; Duration activeForegroundDuration = Duration.zero; Duration? duration; bool reminderShown = false; bool stopRequested = false; String? activeActivityId;
  void startActivity(String activityId, DateTime now) { if (startedAt == null || stopRequested) { startedAt = now; activeForegroundDuration = Duration.zero; reminderShown = false; stopRequested = false; } activeActivityId = activityId; foregroundStartedAt ??= now; notifyListeners(); }
  void pause(DateTime now) { if (foregroundStartedAt != null) { activeForegroundDuration += now.difference(foregroundStartedAt!); foregroundStartedAt = null; notifyListeners(); } }
  void resume(DateTime now) { foregroundStartedAt ??= now; notifyListeners(); }
  bool tick(DateTime now) { final elapsed = activeForegroundDuration + (foregroundStartedAt == null ? Duration.zero : now.difference(foregroundStartedAt!)); if (duration != null && elapsed >= duration! && !reminderShown) { reminderShown = true; notifyListeners(); return true; } return false; }
  void requestStop() { stopRequested = true; notifyListeners(); }
  void applySafeBoundary() { if (stopRequested) { reset(); } }
  void reset() { startedAt = null; foregroundStartedAt = null; activeForegroundDuration = Duration.zero; duration = null; reminderShown = false; stopRequested = false; activeActivityId = null; notifyListeners(); }
}
