// Automatic FlutterFlow imports
import 'dart:developer';

import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:supabase_flutter/supabase_flutter.dart';

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
Future<bool> insertUserProfileInSupbase(
    int? userId, String? username, int? branchId, String fcmToken) async {
  final supbase = Supabase.instance.client;
  final loginuser = supbase.auth.currentUser;

  if (loginuser == null) {
    return false;
  }
  try {
    log('inster userProfile in supabse with $userId, $username, $branchId, $fcmToken');
    await supbase.from('user_profile').upsert(
      {
        'user_id': userId,
        'user_name': username,
        'branch_id': branchId??2,
        'fcm_token': fcmToken
      },
      onConflict: 'user_id',
    );
    return true;
  } catch (e) {
    print('unepected error ${e.toString()}');
    return false;
  }
  // //As we are nomore uploading data on supabase
  //return true;
}
