import 'package:flutter_test/flutter_test.dart';
import 'package:little_explorer/core/interaction/session_controller.dart';

void main() {
  test('accumulates foreground time only', () {
    final c = SessionController();
    final t = DateTime(2026, 1, 1);
    c.startActivity('a', t);
    c.pause(t.add(const Duration(seconds: 5)));
    c.resume(t.add(const Duration(seconds: 20)));
    c.pause(t.add(const Duration(seconds: 23)));
    expect(c.activeForegroundDuration, const Duration(seconds: 8));
  });
}
