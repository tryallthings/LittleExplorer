import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'progress_models.dart';

class SettingsRepository {
  SettingsRepository(this.preferences);
  final SharedPreferences preferences;
  static const key = 'caregiver_settings';
  String? get raw => preferences.getString(key);
  CaregiverSettings load() { try { final rawValue = raw; if (rawValue == null) return const CaregiverSettings(); final json = jsonDecode(rawValue); if (json is! Map) return const CaregiverSettings(); return CaregiverSettings.fromJson(Map<String, dynamic>.from(json)); } catch (_) { return const CaregiverSettings(); } }
  Future<void> save(CaregiverSettings settings) => preferences.setString(key, jsonEncode(settings.toJson()));
  Future<void> reset() => preferences.remove(key);
}
