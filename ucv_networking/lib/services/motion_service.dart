import 'dart:async';
import 'dart:math';

import '../models/daily_activity.dart';
import '../models/motion_event.dart';
import '../models/system_config.dart';
import '../models/system_status.dart';

class MotionService {
  final _random = Random();
  final _events = <MotionEvent>[];
  final _hourlyCounts = List<int>.filled(24, 0);

  SystemStatus _status = SystemStatus(
    isActive: true,
    lastDetection: DateTime.now().subtract(const Duration(minutes: 3)),
    todayEvents: 0,
    activityLevel: 0.45,
    connectionStatus: ConnectionStatus.online,
    deviceId: 'UCV-MG-2026-001',
  );

  SystemConfig _config = const SystemConfig(
    sensitivity: 6,
    monitoringEnabled: true,
    scheduleStart: '08:00',
    scheduleEnd: '22:00',
    notificationsEnabled: true,
  );

  Timer? _simulationTimer;

  SystemStatus get status => _status;
  SystemConfig get config => _config;
  List<MotionEvent> get events => List.unmodifiable(_events);
  List<DailyActivity> get hourlyActivity =>
      List.generate(24, (h) => DailyActivity(hour: h, eventCount: _hourlyCounts[h]));

  void initialize() {
    _seedInitialEvents();
    _recalculateStats();
    _startSimulation();
  }

  void dispose() {
    _simulationTimer?.cancel();
  }

  void _seedInitialEvents() {
    final now = DateTime.now();
    const zones = [
      'Entrada principal',
      'Pasillo norte',
      'Área de servidores',
      'Laboratorio redes',
    ];

    for (var i = 0; i < 18; i++) {
      final timestamp = now.subtract(Duration(minutes: i * 7 + _random.nextInt(4)));
      final hour = timestamp.hour;
      _hourlyCounts[hour]++;

      _events.add(
        MotionEvent(
          id: 'evt-${timestamp.millisecondsSinceEpoch}',
          timestamp: timestamp,
          type: MotionEventType.motion,
          intensity: 0.4 + _random.nextDouble() * 0.6,
          zone: zones[_random.nextInt(zones.length)],
        ),
      );
    }

    _events.sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }

  void _startSimulation() {
    _simulationTimer = Timer.periodic(const Duration(seconds: 8), (_) {
      if (!_status.isActive || !_config.monitoringEnabled) return;
      if (_random.nextDouble() > _config.sensitivity / 12) return;

      registerMotion(
        zone: _random.nextBool() ? 'Entrada principal' : 'Pasillo norte',
        intensity: 0.5 + _random.nextDouble() * 0.5,
      );
    });
  }

  void registerMotion({required String zone, required double intensity}) {
    final now = DateTime.now();
    final event = MotionEvent(
      id: 'evt-${now.millisecondsSinceEpoch}',
      timestamp: now,
      type: MotionEventType.motion,
      intensity: intensity,
      zone: zone,
    );

    _events.insert(0, event);
    _hourlyCounts[now.hour]++;

    _status = _status.copyWith(
      lastDetection: now,
      todayEvents: _status.todayEvents + 1,
      activityLevel: (intensity * 0.6 + _status.activityLevel * 0.4).clamp(0.0, 1.0),
      connectionStatus: ConnectionStatus.online,
    );
  }

  void toggleSystem(bool enabled) {
    _status = _status.copyWith(isActive: enabled);
    _config = _config.copyWith(monitoringEnabled: enabled);
  }

  void updateConfig(SystemConfig newConfig) {
    _config = newConfig;
    _status = _status.copyWith(isActive: newConfig.monitoringEnabled);
  }

  void _recalculateStats() {
    final today = DateTime.now();
    final todayEvents = _events.where((e) {
      return e.timestamp.year == today.year &&
          e.timestamp.month == today.month &&
          e.timestamp.day == today.day;
    }).length;

    final lastDetection = _events.isNotEmpty ? _events.first.timestamp : null;
    final maxHourly = _hourlyCounts.reduce(max);
    final activityLevel = maxHourly == 0 ? 0.0 : (todayEvents / (maxHourly * 3)).clamp(0.0, 1.0);

    _status = _status.copyWith(
      todayEvents: todayEvents,
      lastDetection: lastDetection,
      activityLevel: activityLevel,
    );
  }

  List<MotionEvent> eventsForDate(DateTime date) {
    return _events.where((event) {
      return event.timestamp.year == date.year &&
          event.timestamp.month == date.month &&
          event.timestamp.day == date.day;
    }).toList();
  }

  int get totalEventsThisMonth => _events.length;

  double get dailyAverage => _events.isEmpty ? 0 : _events.length / 12;

  String get mostActiveDay => 'Lunes';
}
