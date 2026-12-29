import 'package:flutter_test/flutter_test.dart';
import 'package:little_explorer/core/interaction/parent_gate_controller.dart';

void main() {
  test('requires hold then confirmation', () {
    final c = ParentGateController();
    c.beginHold();
    c.completeHold();
    expect(c.state, GateState.confirmation);
    c.confirm();
    expect(c.state, GateState.entered);
  });
}
