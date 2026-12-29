import 'package:flutter_test/flutter_test.dart';
import 'package:little_explorer/core/interaction/session_controller.dart';

void main() {
  testWidgets('session retains foreground time across activity changes', (
    tester,
  ) async {
    final c = SessionController();
    final t = DateTime(2026, 1, 1);
    c.startActivity('a', t);
    c.pause(t.add(const Duration(seconds: 3)));
    c.startActivity('b', t.add(const Duration(seconds: 10)));
    c.pause(t.add(const Duration(seconds: 12)));
    expect(c.activeForegroundDuration, const Duration(seconds: 5));
  });

  testWidgets('home/activity changes keep one session and cold start resets', (
    tester,
  ) async {
    final c = SessionController();
    final t = DateTime(2026, 1, 1);
    c.startActivity('game_a', t, sessionDuration: const Duration(seconds: 5));
    c.pause(t.add(const Duration(seconds: 2)));
    c.enterHome(t.add(const Duration(seconds: 10)));
    c.startActivity('game_b', t.add(const Duration(seconds: 12)));
    c.pause(t.add(const Duration(seconds: 15)));
    expect(c.activeForegroundDuration, const Duration(seconds: 5));
    expect(c.startedAt, t);
    c.reset();
    expect(c.startedAt, isNull);
    expect(c.activeForegroundDuration, Duration.zero);
  });

  testWidgets(
    'duration becomes pending and reminder is shown once at boundary',
    (tester) async {
      final c = SessionController();
      final t = DateTime(2026, 1, 1);
      c.startActivity('game', t, sessionDuration: const Duration(seconds: 3));
      expect(c.tick(t.add(const Duration(seconds: 3))), isTrue);
      expect(c.reminderState, ReminderState.pendingBoundary);
      expect(c.completeNaturalBoundary(), isTrue);
      expect(c.reminderState, ReminderState.shown);
      expect(c.completeNaturalBoundary(), isFalse);
    },
  );

  testWidgets(
    'stop is applied at a safe boundary and next activity starts anew',
    (tester) async {
      final c = SessionController();
      final t = DateTime(2026, 1, 1);
      c.startActivity('game_a', t);
      c.requestStop();
      expect(c.startedAt, isNotNull);
      c.completeNaturalBoundary();
      expect(c.startedAt, isNull);
      c.startActivity('game_b', t.add(const Duration(minutes: 1)));
      expect(c.startedAt, t.add(const Duration(minutes: 1)));
    },
  );

  testWidgets(
    'no duration never becomes due and duration changes apply next session',
    (tester) async {
      final c = SessionController();
      final t = DateTime(2026, 1, 1);
      c.startActivity('first', t, sessionDuration: const Duration(seconds: 2));
      c.startActivity(
        'same-session',
        t.add(const Duration(seconds: 5)),
        sessionDuration: const Duration(seconds: 20),
      );
      expect(c.duration, const Duration(seconds: 2));
      expect(c.tick(t.add(const Duration(seconds: 2))), isTrue);
      c.reset();
      c.startActivity('next', t.add(const Duration(minutes: 1)));
      expect(c.duration, isNull);
      expect(c.tick(t.add(const Duration(minutes: 2))), isFalse);
    },
  );
}
