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

import 'package:firebase_core/firebase_core.dart';

import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';

/// Set your action name, define your arguments and return parameter, and then
/// add the boilerplate code using the green button on the right!
Future<String?> getAndSaveFcmToken() async {
  try {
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

      FirebaseMessaging messaging = FirebaseMessaging.instance;
      String? token = await messaging.getToken();
      print('FCM Token is $token');
      return token;
    }
  } catch (e) {
    print('Error initializing Firebase or getting token: $e');
    return null;
  }
}
