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

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

/// Use this to create UserSession variable from Login Request.
/// To be used later when showing jobs in webview
Future saveUserSession(
  int userId,
  String userName,
  String token,
  bool isGCCD,
  int role,
  int expiresIn,
  String? jobId,
) async {
  try {
    // Add your function code here!
    final expiryDateTime = DateTime.now()
        .toUtc()
        .add(Duration(seconds: expiresIn))
        .toIso8601String();

    final normalizedJobId =
        (jobId == null || jobId.trim().isEmpty) ? null : jobId;

    final sessionJson = {
      "UserId": userId,
      "UserName": userName,
      "Token": token,
      "IsGCCD": isGCCD,
      "Role": role,
      "ExpiresIn": expiresIn,
      "ExpiryTimeStamp": expiryDateTime,
      "JobId": normalizedJobId,
    };

    // Convert JSON → String
    final jsonString = jsonEncode(sessionJson);

    // Convert String → Base64
    final base64Session = base64Encode(utf8.encode(jsonString));

    // Save to SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("UserSession", base64Session);
    await prefs.setInt("UserId", userId);
  } catch (e) {
    debugPrint("Error: $e");
  }
}
