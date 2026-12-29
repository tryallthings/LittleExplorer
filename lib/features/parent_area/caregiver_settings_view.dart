import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/progress/progress_models.dart';
import '../../core/progress/settings_repository.dart';

class CaregiverSettingsView extends StatefulWidget {
  const CaregiverSettingsView({super.key});
  @override
  State<CaregiverSettingsView> createState() => _CaregiverSettingsViewState();
}

class _CaregiverSettingsViewState extends State<CaregiverSettingsView> {
  CaregiverSettings settings = const CaregiverSettings();
  SettingsRepository? repository;
  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      repository = SettingsRepository(p);
      settings = repository!.load();
    });
  }

  Future<void> _save(CaregiverSettings next) async {
    setState(() => settings = next);
    await repository?.save(next);
  }

  @override
  Widget build(BuildContext context) => Column(
    children: [
      SwitchListTile(
        title: const Text('Âm thanh'),
        value: settings.soundEnabled,
        onChanged: (v) => _save(settings.copyWith(soundEnabled: v)),
      ),
      SwitchListTile(
        title: const Text('Lời kể'),
        value: settings.narrationEnabled,
        onChanged: (v) => _save(settings.copyWith(narrationEnabled: v)),
      ),
      DropdownButtonFormField<int?>(
        decoration: const InputDecoration(labelText: 'Thời lượng phiên'),
        value: settings.sessionDurationMinutes,
        items: const [
          DropdownMenuItem(value: null, child: Text('Không giới hạn')),
          DropdownMenuItem(value: 10, child: Text('10 phút')),
          DropdownMenuItem(value: 20, child: Text('20 phút')),
        ],
        onChanged: (v) => _save(
          v == null
              ? settings.copyWith(clearDuration: true)
              : settings.copyWith(sessionDurationMinutes: v),
        ),
      ),
      SwitchListTile(
        title: const Text('Nhắc ở điểm dừng tự nhiên'),
        value: settings.sessionReminderEnabled,
        onChanged: (v) => _save(settings.copyWith(sessionReminderEnabled: v)),
      ),
      OutlinedButton(
        onPressed: () async {
          await repository?.reset();
          if (mounted) setState(() => settings = const CaregiverSettings());
        },
        child: const Text('Đặt lại cài đặt'),
      ),
    ],
  );
}
