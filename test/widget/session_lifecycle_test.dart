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
}
