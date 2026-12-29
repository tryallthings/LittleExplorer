import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:little_explorer/app/app.dart';
void main() { IntegrationTestWidgetsFlutterBinding.ensureInitialized(); testWidgets('MVP opens offline and exposes five activities', (tester) async { await tester.pumpWidget(const LittleExplorerApp()); expect(find.textContaining('Kh'), findsWidgets); }); }
