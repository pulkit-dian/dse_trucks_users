import 'dart:convert';
import 'dart:io';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:firebase_core/firebase_core.dart';

@pragma('vm:entry-point')
Future<void> fcmBackgroundHandler(RemoteMessage message) async {
  if (Firebase.apps.isEmpty) {
    await Firebase.initializeApp(
      options: FirebaseOptions(
        apiKey: Platform.isAndroid
            ? 'AIzaSyBBqFXXxQ3xjoDkjTiizzqceaKeWnKD5eM'
            : 'AIzaSyAMDNhFqlEjnofVJXuNsFEWKkWCwTOLwY0',
        appId: Platform.isAndroid
            ? '1:1059436249920:android:200b9658bf10dd052f30a5'
            : '1:1059436249920:ios:8310b52a3a6b12d42f30a5',
        messagingSenderId: '1059436249920',
        projectId: 'dse-trucks-driver-app',
        storageBucket: "dse-trucks-driver-app.firebasestorage.app",
      ),
    );
  }
}

class NotificationService {
  static final _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final _notificationsPlugin = FlutterLocalNotificationsPlugin();

  // Channels
  static const AndroidNotificationChannel channel = AndroidNotificationChannel(
    'high_importance_channel', // The unique ID for the Android system
    'High Importance Notifications', // The name users see in their phone settings
    importance: Importance.max, // Tells Android to "pop up" the notification
    playSound: true,
  );

  Future<void> init() async {
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(
        options: FirebaseOptions(
          apiKey: Platform.isAndroid
              ? 'AIzaSyBBqFXXxQ3xjoDkjTiizzqceaKeWnKD5eM'
              : 'AIzaSyAMDNhFqlEjnofVJXuNsFEWKkWCwTOLwY0',
          appId: Platform.isAndroid
              ? '1:1059436249920:android:200b9658bf10dd052f30a5'
              : '1:1059436249920:ios:8310b52a3a6b12d42f30a5',
          messagingSenderId: '1059436249920',
          projectId: 'dse-trucks-driver-app',
          storageBucket: "dse-trucks-driver-app.firebasestorage.app",
        ),
      );
    }

    // 2. Request Permissions (Android 13+)
    await FirebaseMessaging.instance.requestPermission();

    if (Platform.isIOS) {
      await FirebaseMessaging.instance
          .setForegroundNotificationPresentationOptions(
        alert: false,
        badge: true,
        sound: true,
      );
    }

    const androidInitialize =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const initializationSettings = InitializationSettings(
      android: androidInitialize,
      iOS: DarwinInitializationSettings(),
    );

    await _notificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        // TODO: Handle foreground notification tab
      },
    );
  }

  // function to Show Notifiction
  Future<void> showNotification(RemoteMessage message) async {
    // Determine title and body from either notification object or data payload
    String? title = message.notification?.title ?? message.data['title'];
    String? body = message.notification?.body ?? message.data['body'];

    // If both are null, it's an "empty" notification - don't show it.
    if (title == null && body == null) {
      return;
    }

    String payload = jsonEncode(message.data);

    await _notificationsPlugin.show(
      message.hashCode,
      title ?? 'New Notification',
      body ?? '',
      NotificationDetails(
        android: AndroidNotificationDetails(
          channel.id,
          channel.name,
          importance: channel.importance,
          priority: Priority.high,
          icon: '@mipmap/ic_launcher',
        ),
        iOS: const DarwinNotificationDetails(),
      ),
      payload: payload,
    );
  }
}
