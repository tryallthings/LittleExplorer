import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:little_explorer/core/interaction/session_controller.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('session excludes background time', (tester) async {
    final c = SessionController();
    final t = DateTime(2026, 1, 1);
    c.startActivity('game_a', t);
    c.pause(t.add(const Duration(seconds: 2)));
    c.resume(t.add(const Duration(seconds: 20)));
    c.pause(t.add(const Duration(seconds: 23)));
    expect(c.activeForegroundDuration, const Duration(seconds: 5));
  });
}
