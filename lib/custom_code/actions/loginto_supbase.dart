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

import 'package:supabase_flutter/supabase_flutter.dart';

/// Set your action name, define your arguments and return parameter, and then
/// add the boilerplate code using the green button on the right!
Future<bool> logintoSupbase() async {
  try {
    final res = await Supabase.instance.client.auth.signInWithPassword(
      email: 'test2@dianapps.com',
      password: '/vqDQwU8V?Zi6sC',
    );
    print('Login resposne from supabase is $res');

    return true;
  } catch (e) {
    print('error for login is ${e.toString()}');
    return false;
  }
}
