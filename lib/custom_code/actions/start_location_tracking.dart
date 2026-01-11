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

import 'dart:async';

import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Timer? _locationTimer;
int? _userId;
bool _isInitializing = false;

Future<bool> startLocationTracking() async {
  // Prevent multiple timers and concurrent initializations
  if (_isInitializing || (_locationTimer != null && _locationTimer!.isActive)) {
    return false;
  }

  _isInitializing = true;

  try {
    // 1️⃣ Check location services
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return true;

    // 2️⃣ Check permission
    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      return true;
    }

    if (_userId == null) {
      final prefs = await SharedPreferences.getInstance();
      _userId = prefs.getInt("UserId");
    }

    // 3️⃣ Start periodic tracking
    _locationTimer = Timer.periodic(
      const Duration(seconds: 120),
      (_) async {
        try {
          if (!FFAppState().isLocationSharingEnabled) {
            _locationTimer?.cancel();
            _locationTimer = null;
            _userId = null;
            debugPrint('Cancelling location updates');
            return;
          }

          final position = await Geolocator.getCurrentPosition();

          final supabase = Supabase.instance.client;
          final user = supabase.auth.currentUser;
          if (user == null) return;
          final locationString =
              'SRID=4326;POINT(${position.longitude} ${position.latitude})';

          final dataToInsert = {
            'user_id': _userId,
            'location': locationString,
          };

          await supabase.from('location_data').insert([dataToInsert]);
        } catch (e) {
          debugPrint('Location error in timer: $e');
        }
      },
    );

    return false;
  } catch (e) {
    debugPrint('Location error: $e');
    return false;
  } finally {
    _isInitializing = false;
  }
}
