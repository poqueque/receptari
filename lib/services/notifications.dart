import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:receptari/repositories/firebase_recipe_repository.dart';
import 'package:receptari/screens/recipe_detail_screen.dart';
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();
  static NotificationService get instance => _instance;

  final plugin = FlutterLocalNotificationsPlugin();
  final navigatorKey = GlobalKey<NavigatorState>();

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
      onDidReceiveNotificationResponse: (response) {
        openRecipe(response.payload);
      },
    );
    FirebaseMessaging.onMessage.listen(showMesage);
    FirebaseMessaging.onMessageOpenedApp.listen(openMessage);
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

  void showMesage(RemoteMessage event) {
    debugPrint("S'ha rebut un missatge: ${event.notification?.title}");
    final notification = event.notification;
    if (notification == null) return;
    plugin.show(
      id: notification.hashCode,
      title: notification.title,
      payload: event.data['recipeId'],
      body: notification.body,
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          'news',
          'Novetats',
          importance: .max,
          priority: .high,
        ),
      ),
    );
  }

  Future<bool> subcribeNewRecipes() async {
    final settings = await FirebaseMessaging.instance.requestPermission();
    if (settings.authorizationStatus == .denied) {
      return false;
    }
    await FirebaseMessaging.instance.subscribeToTopic('new_recipe_messages');
    return true;
  }

  Future<void> unsubscribeNewRecipes() async {
    await FirebaseMessaging.instance.unsubscribeFromTopic(
      'new_recipe_messages',
    );
  }

  Future<void> openRecipe(String? recipeId) async {
    if (recipeId == null) return;
    if (FirebaseAuth.instance.currentUser == null) return;
    final recipeRepository = FirebaseRecipeRepository();
    final id = int.tryParse(recipeId);
    if (id == null) return;
    final recipe = await recipeRepository.getRecipeSummary(id);

    navigatorKey.currentState!.push(
      MaterialPageRoute(
        builder: (context) => RecipeDetailScreen(recipe: recipe),
      ),
    );
  }

  void openMessage(RemoteMessage event) {
    openRecipe(event.data['recipeId']);
  }

  Future<void> openInitialMessage() async {
    final event = await FirebaseMessaging.instance.getInitialMessage();
    if (event == null) return;
    openMessage(event);
  }
}
