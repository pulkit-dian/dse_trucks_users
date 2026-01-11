import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/auth/custom_auth/auth_util.dart';

DateTime? convertExpiryToDateTime(int? expiresIn) {
  if (expiresIn == null) return null;
  try {
    return DateTime.now().toUtc().add(Duration(seconds: expiresIn));
  } catch (e) {
    return null;
  }
}

String? uploadChatImage(
  FFUploadedFile? file,
  String? userid,
) {
  return null;
}
