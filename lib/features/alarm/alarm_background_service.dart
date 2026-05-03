import 'package:flutter/foundation.dart';
import 'package:wakey/features/alarm/alarm_storage.dart';

class AlarmBackgroundService {
  /// Called on app start: reschedules active alarms and cleans up expired ones.
  static Future<void> init() async {
    try {
      await AlarmStorage.rescheduleAllAlarms();
      await AlarmStorage.cleanupExpiredAlarms();
    } catch (e) {
      debugPrint('Background service init error: $e');
    }
  }
}
