enum ConnectionStatus { online, offline, connecting }

class SystemStatus {
  const SystemStatus({
    required this.isActive,
    required this.lastDetection,
    required this.todayEvents,
    required this.activityLevel,
    required this.connectionStatus,
    required this.deviceId,
  });

  final bool isActive;
  final DateTime? lastDetection;
  final int todayEvents;
  final double activityLevel;
  final ConnectionStatus connectionStatus;
  final String deviceId;

  SystemStatus copyWith({
    bool? isActive,
    DateTime? lastDetection,
    int? todayEvents,
    double? activityLevel,
    ConnectionStatus? connectionStatus,
    String? deviceId,
  }) {
    return SystemStatus(
      isActive: isActive ?? this.isActive,
      lastDetection: lastDetection ?? this.lastDetection,
      todayEvents: todayEvents ?? this.todayEvents,
      activityLevel: activityLevel ?? this.activityLevel,
      connectionStatus: connectionStatus ?? this.connectionStatus,
      deviceId: deviceId ?? this.deviceId,
    );
  }
}
