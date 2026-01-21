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

import 'dart:math';

import 'package:image_picker/image_picker.dart';

import 'package:path/path.dart' as p;

import 'package:supabase_flutter/supabase_flutter.dart';

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
Future<bool> insertMsgSupabase(
  String userid,
  String branchid,
  String? message,
  List<String>? attachments,
) async {
  final supabase = Supabase.instance.client;
  final loginUser = supabase.auth.currentUser;

  if (loginUser == null) {
    return false;
  }
  print(
      "in the insertmsg attcjement is $attachments, for $userid and message $message");
  try {
    await supabase.from('messages_data').insert({
      'user_id': int.tryParse(userid),
      'branch_id': int.tryParse(branchid),
      'message': message,
      'attachments': attachments,
      'sender': 'USER'
    });

    return true;
  } catch (e) {
    debugPrint("error is ${e.toString}");
    return false;
  }
}
