import 'package:flutter/foundation.dart';

enum GateState { idle, holding, confirmation, entered }

class ParentGateController extends ChangeNotifier {
  GateState state = GateState.idle;
  void beginHold() {
    state = GateState.holding;
    notifyListeners();
  }

  void completeHold() {
    if (state == GateState.holding) {
      state = GateState.confirmation;
      notifyListeners();
    }
  }

  void confirm() {
    if (state == GateState.confirmation) {
      state = GateState.entered;
      notifyListeners();
    }
  }

  void reset() {
    state = GateState.idle;
    notifyListeners();
  }
}
