class CaregiverSettings {
  const CaregiverSettings({
    this.soundEnabled = true,
    this.narrationEnabled = true,
    this.sessionDurationMinutes,
    this.sessionReminderEnabled = true,
    this.schemaVersion = 1,
  });
  final bool soundEnabled;
  final bool narrationEnabled;
  final int? sessionDurationMinutes;
  final bool sessionReminderEnabled;
  final int schemaVersion;
  CaregiverSettings copyWith({
    bool? soundEnabled,
    bool? narrationEnabled,
    int? sessionDurationMinutes,
    bool clearDuration = false,
    bool? sessionReminderEnabled,
  }) => CaregiverSettings(
    soundEnabled: soundEnabled ?? this.soundEnabled,
    narrationEnabled: narrationEnabled ?? this.narrationEnabled,
    sessionDurationMinutes: clearDuration
        ? null
        : sessionDurationMinutes ?? this.sessionDurationMinutes,
    sessionReminderEnabled:
        sessionReminderEnabled ?? this.sessionReminderEnabled,
  );
  Map<String, dynamic> toJson() => {
    'schemaVersion': schemaVersion,
    'soundEnabled': soundEnabled,
    'narrationEnabled': narrationEnabled,
    'sessionDurationMinutes': sessionDurationMinutes,
    'sessionReminderEnabled': sessionReminderEnabled,
  };
  factory CaregiverSettings.fromJson(Map<String, dynamic> json) =>
      CaregiverSettings(
        soundEnabled: json['soundEnabled'] is bool
            ? json['soundEnabled']
            : true,
        narrationEnabled: json['narrationEnabled'] is bool
            ? json['narrationEnabled']
            : true,
        sessionDurationMinutes:
            json['sessionDurationMinutes'] is int &&
                (json['sessionDurationMinutes'] as int) > 0
            ? json['sessionDurationMinutes']
            : null,
        sessionReminderEnabled: json['sessionReminderEnabled'] is bool
            ? json['sessionReminderEnabled']
            : true,
        schemaVersion:
            json['schemaVersion'] is int && json['schemaVersion'] == 1 ? 1 : 1,
      );
}

class ActivityHistoryEntry {
  const ActivityHistoryEntry({
    required this.activityId,
    required this.openedAt,
    this.played = false,
  });
  final String activityId;
  final DateTime openedAt;
  final bool played;
  ActivityHistoryEntry copyWith({bool? played}) => ActivityHistoryEntry(
    activityId: activityId,
    openedAt: openedAt,
    played: played ?? this.played,
  );
  Map<String, dynamic> toJson() => {
    'activityId': activityId,
    'openedAt': openedAt.toIso8601String(),
    'played': played,
  };
  factory ActivityHistoryEntry.fromJson(Map<String, dynamic> json) =>
      ActivityHistoryEntry(
        activityId: json['activityId'] as String,
        openedAt: DateTime.parse(json['openedAt'] as String),
        played: json['played'] == true,
      );
}
