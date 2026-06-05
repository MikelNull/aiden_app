import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import '../core/data/app_copy.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    tz.initializeTimeZones();
    const androidInit =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const settings = InitializationSettings(android: androidInit);
    await _plugin.initialize(settings);
  }

  static Future<void> scheduleDailyReminder(int hour, int minute) async {
    final now = tz.TZDateTime.now(tz.local);
    var scheduled = tz.TZDateTime(
        tz.local, now.year, now.month, now.day, hour, minute);
    if (scheduled.isBefore(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    try {
      await _plugin.zonedSchedule(
        1,
        'AIDEN',
        AppCopy.notifRecordatorio.isNotEmpty
            ? AppCopy.notifRecordatorio
            : 'Tu DataPet te espera. Mantén tu racha.',
        scheduled,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'aiden_daily',
            'Recordatorio diario',
            channelDescription: 'Recordatorio para estudiar con AIDEN',
            importance: Importance.defaultImportance,
            priority: Priority.defaultPriority,
          ),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        matchDateTimeComponents: DateTimeComponents.time,
      );
    } catch (_) {}
  }

  /// Aviso si llevas más de 24h sin abrir la app (llamar desde home).
  static Future<void> notifyPetMissesYou(String petName) async {
    try {
      await _plugin.show(
        2,
        '$petName te extraña',
        'Vuelve a AIDEN y mantén tu racha de aprendizaje.',
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'aiden_pet',
            'Tu DataPet',
            channelDescription: 'Mensajes de tu mascota',
            importance: Importance.high,
            priority: Priority.high,
          ),
        ),
      );
    } catch (_) {}
  }

  static Future<void> notifyStreakAtRisk(int streak) async {
    if (streak < 2) return;
    try {
      await _plugin.show(
        3,
        '¡Racha en peligro!',
        'Llevas $streak días seguidos. No pierdas tu progreso hoy.',
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'aiden_streak',
            'Rachas',
            importance: Importance.high,
            priority: Priority.high,
          ),
        ),
      );
    } catch (_) {}
  }

  static Future<void> notifyLevelUp(int level, String petName) async {
    try {
      await _plugin.show(
        4,
        '¡$petName subió de nivel!',
        'Alcanzaste el nivel $level. Nuevas funciones desbloqueadas.',
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'aiden_level',
            'Progreso',
            importance: Importance.defaultImportance,
          ),
        ),
      );
    } catch (_) {}
  }

  static Future<void> cancelAll() async {
    try {
      await _plugin.cancelAll();
    } catch (_) {}
  }
}
