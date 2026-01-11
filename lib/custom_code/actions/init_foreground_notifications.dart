// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:d_s_e_trucks_driver/custom_code/notification_service.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:firebase_core/firebase_core.dart';

Future<void> initForegroundNotifications() async {
  print('in the initForegroundNotification');
  // Add your function code here!
  try {
    final service = NotificationService();
    await service.init();
    //register the backgorund handler defien in notificationservice
    FirebaseMessaging.onBackgroundMessage(fcmBackgroundHandler);

    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      print('forefround message received');
      service.showNotification(message);
    });
    //for handling message tap in backgorund state
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print('notification tap for background navigation');
      //_handleNotificationInteraction(message);
    });
  } catch (e) {
    print('error in initnotification fun $e');
  }
}
