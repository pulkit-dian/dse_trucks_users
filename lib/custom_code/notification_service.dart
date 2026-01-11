import 'dart:convert';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:firebase_core/firebase_core.dart';

@pragma('vm:entry-point')
Future<void> fcmBackgroundHandler(RemoteMessage message) async {
  print('int the fcmbackgroundhandleer');
  if (Firebase.apps.isEmpty) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
      apiKey: 'AIzaSyBBqFXXxQ3xjoDkjTiizzqceaKeWnKD5eM',
      appId: '1:1059436249920:android:200b9658bf10dd052f30a5',
      messagingSenderId: '1059436249920',
      projectId: 'dse-trucks-driver-app',
      storageBucket: "dse-trucks-driver-app.firebasestorage.app",
    ));
  }
  final service = NotificationService();
  await service.init();
  await service.showNotification(message);
}

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

//Channels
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
        apiKey: 'AIzaSyBBqFXXxQ3xjoDkjTiizzqceaKeWnKD5eM',
        appId: '1:1059436249920:android:200b9658bf10dd052f30a5',
        messagingSenderId: '1059436249920',
        projectId: 'dse-trucks-driver-app',
        storageBucket: "dse-trucks-driver-app.firebasestorage.app",
      ));
    }

    //     // 2. Request Permissions (Android 13+)
    await FirebaseMessaging.instance.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
//Not Working in the andorid
    // await FirebaseMessaging.instance
    //     .setForegroundNotificationPresentationOptions(
    //   alert: false,
    //   badge: true,
    //   sound: true,
    // );

    const AndroidInitializationSettings androidInitialize =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings initializationSettings =
        InitializationSettings(
      android: androidInitialize,
    );

    await _notificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        print("Notification payload: ${response.payload}");
      },
    );

    await _notificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
  }

  // function to Show Notifiction
  Future<void> showNotification(RemoteMessage message) async {
    String title =
        // message.notification?.title ??
        message.data['title'] ?? 'New Notification';
    String body =
        //message.notification?.body ??
        message.data['body'] ?? '';
    String payload = jsonEncode(message.data);

    await _notificationsPlugin.show(
      message.hashCode,
      title,
      body,
      NotificationDetails(
          android: AndroidNotificationDetails(
        channel.id,
        channel.name,
        channelDescription: channel.description,
        importance: channel.importance,
        priority: Priority.high,
        icon: '@mipmap/ic_launcher',
        ticker: 'ticker',
      )),
      payload: payload,
    );
  }
}
