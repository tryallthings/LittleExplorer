import 'package:flutter/material.dart';

import 'caregiver_settings_view.dart';
import 'activity_history_view.dart';
import 'session_reminder_view.dart';
import '../../core/interaction/session_controller.dart';

class ParentAreaScreen extends StatelessWidget {
  const ParentAreaScreen({super.key, this.sessionController});
  final SessionController? sessionController;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Khu vực người chăm sóc')),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const CaregiverSettingsView(),
        const SizedBox(height: 24),
        const ActivityHistoryView(),
        const SizedBox(height: 24),
        SessionReminderView(
          onStop: () {
            sessionController?.requestStop();
            sessionController?.completeNaturalBoundary();
            if (context.mounted) {
              Navigator.of(context).popUntil((route) => route.isFirst);
            }
          },
        ),
      ],
    ),
  );
}
