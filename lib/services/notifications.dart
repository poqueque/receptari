import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();
  static NotificationService get instance => _instance;

  final plugin = FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    await plugin.initialize(
      settings: InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
    );
  }

  Future<void> scheduleTimer(int seconds, String title) async {
    await plugin.zonedSchedule(
      id: 0,
      title: title,
      scheduledDate: tz.TZDateTime.now(tz.UTC).add(Duration(seconds: seconds)),
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          'cooking_timer',
          'Temporitzador de cuina',
          importance: .max,
          priority: .high,
        ),
      ),
      androidScheduleMode: .exactAllowWhileIdle,
    );
  }

  Future<void> requestPermissions() async {
    final android = plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (android != null) {
      await android.requestNotificationsPermission();
      await android.requestExactAlarmsPermission();
    }

    final ios = plugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();
    if (ios != null) {
      await ios.requestPermissions(alert: true, sound: true);
    }
  }

  Future<void> cancelTimer() async {
    await plugin.cancel(id: 0);
  }
}
