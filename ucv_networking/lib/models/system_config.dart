class SystemConfig {
  const SystemConfig({
    required this.sensitivity,
    required this.monitoringEnabled,
    required this.scheduleStart,
    required this.scheduleEnd,
    required this.notificationsEnabled,
  });

  final int sensitivity;
  final bool monitoringEnabled;
  final String scheduleStart;
  final String scheduleEnd;
  final bool notificationsEnabled;

  SystemConfig copyWith({
    int? sensitivity,
    bool? monitoringEnabled,
    String? scheduleStart,
    String? scheduleEnd,
    bool? notificationsEnabled,
  }) {
    return SystemConfig(
      sensitivity: sensitivity ?? this.sensitivity,
      monitoringEnabled: monitoringEnabled ?? this.monitoringEnabled,
      scheduleStart: scheduleStart ?? this.scheduleStart,
      scheduleEnd: scheduleEnd ?? this.scheduleEnd,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    );
  }
}
