import 'package:flutter/material.dart';

import '../../core/interaction/parent_gate_controller.dart';

class ParentGateView extends StatefulWidget {
  const ParentGateView({super.key, required this.onEntered});
  final VoidCallback onEntered;
  @override
  State<ParentGateView> createState() => _ParentGateViewState();
}

class _ParentGateViewState extends State<ParentGateView> {
  final gate = ParentGateController();
  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: gate,
    builder: (context, _) => Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            gate.state == GateState.confirmation
                ? 'Chạm lần nữa để vào khu vực người chăm sóc.'
                : 'Nhấn và giữ trong 3 giây.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: 220,
            height: 72,
            child: GestureDetector(
              onLongPress: gate.completeHold,
              child: FilledButton(
                onPressed: () {
                  if (gate.state == GateState.idle)
                    gate.beginHold();
                  else if (gate.state == GateState.confirmation) {
                    gate.confirm();
                    widget.onEntered();
                  }
                },
                child: Text(
                  gate.state == GateState.confirmation
                      ? 'Xác nhận'
                      : 'Nhấn và giữ',
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
