enum MotionEventType { motion, noMotion }

class MotionEvent {
  const MotionEvent({
    required this.id,
    required this.timestamp,
    required this.type,
    required this.intensity,
    required this.zone,
  });

  final String id;
  final DateTime timestamp;
  final MotionEventType type;
  final double intensity;
  final String zone;

  bool get isMotion => type == MotionEventType.motion;
}
