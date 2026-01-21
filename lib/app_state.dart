import 'package:flutter/material.dart';
import '/backend/schema/structs/index.dart';
import '/backend/api_requests/api_manager.dart';
import 'backend/supabase/supabase.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _isLocationSharingEnabled =
          prefs.getBool('ff_isLocationSharingEnabled') ??
              _isLocationSharingEnabled;
    });
    _safeInit(() {
      _branchid = prefs.getInt('ff_branchid') ?? _branchid;
    });
    _safeInit(() {
      _username = prefs.getString('ff_username') ?? _username;
    });
    _safeInit(() {
      _faceReconization =
          prefs.getBool('ff_faceReconization') ?? _faceReconization;
    });
    _safeInit(() {
      _navigatetochatPage =
          prefs.getBool('ff_navigatetochatPage') ?? _navigatetochatPage;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  bool _isLocationSharingEnabled = true;
  bool get isLocationSharingEnabled => _isLocationSharingEnabled;
  set isLocationSharingEnabled(bool value) {
    _isLocationSharingEnabled = value;
    prefs.setBool('ff_isLocationSharingEnabled', value);
  }

  String _fcmToken = '';
  String get fcmToken => _fcmToken;
  set fcmToken(String value) {
    _fcmToken = value;
  }

  int _branchid = 0;
  int get branchid => _branchid;
  set branchid(int value) {
    _branchid = value;
    prefs.setInt('ff_branchid', value);
  }

  String _username = '';
  String get username => _username;
  set username(String value) {
    _username = value;
    prefs.setString('ff_username', value);
  }

  bool _faceReconization = false;
  bool get faceReconization => _faceReconization;
  set faceReconization(bool value) {
    _faceReconization = value;
    prefs.setBool('ff_faceReconization', value);
  }

  bool _navigatetochatPage = false;
  bool get navigatetochatPage => _navigatetochatPage;
  set navigatetochatPage(bool value) {
    _navigatetochatPage = value;
    prefs.setBool('ff_navigatetochatPage', value);
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
