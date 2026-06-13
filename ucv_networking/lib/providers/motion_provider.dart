import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/daily_activity.dart';
import '../models/motion_event.dart';
import '../models/system_config.dart';
import '../models/system_status.dart';
import '../services/motion_service.dart';

class MotionProvider extends ChangeNotifier {
  final MotionService _service = MotionService();
  Timer? _refreshTimer;

  SystemStatus get status => _service.status;
  SystemConfig get config => _service.config;
  List<MotionEvent> get events => _service.events;
  List<DailyActivity> get hourlyActivity => _service.hourlyActivity;

  int get totalEventsThisMonth => _service.totalEventsThisMonth;
  double get dailyAverage => _service.dailyAverage;
  String get mostActiveDay => _service.mostActiveDay;

  void initialize() {
    _service.initialize();
    _refreshTimer = Timer.periodic(const Duration(seconds: 2), (_) {
      notifyListeners();
    });
    notifyListeners();
  }

  void toggleSystem(bool enabled) {
    _service.toggleSystem(enabled);
    notifyListeners();
  }

  void updateSensitivity(int value) {
    _service.updateConfig(_service.config.copyWith(sensitivity: value));
    notifyListeners();
  }

  void updateSchedule({String? start, String? end}) {
    _service.updateConfig(
      _service.config.copyWith(
        scheduleStart: start,
        scheduleEnd: end,
      ),
    );
    notifyListeners();
  }

  void toggleNotifications(bool enabled) {
    _service.updateConfig(
      _service.config.copyWith(notificationsEnabled: enabled),
    );
    notifyListeners();
  }

  void saveConfig() {
    _service.updateConfig(_service.config);
    notifyListeners();
  }

  List<MotionEvent> eventsForDate(DateTime date) => _service.eventsForDate(date);

  @override
  void dispose() {
    _refreshTimer?.cancel();
    _service.dispose();
    super.dispose();
  }
}
