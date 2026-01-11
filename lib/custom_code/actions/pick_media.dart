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

import 'package:image_picker/image_picker.dart';

Future<List<FFUploadedFile>> pickMedia(String mediaType) async {
  /// MODIFY CODE ONLY BELOW THIS LINE
  final ImagePicker picker = ImagePicker();
  final List<FFUploadedFile> files = [];

  if (mediaType == 'image') {
    final XFile? photo = await picker.pickImage(source: ImageSource.camera);
    if (photo != null) {
      //FFAppState().selectedmediapaths.add(photo.path);
      //FFAppState().selectedMediaTypes.add('image');
      final bytes = await photo.readAsBytes();
      print('in the pickMedia function returning $FFUploadedFile');
      files.add(FFUploadedFile(
        name: photo.name,
        bytes: bytes,
      ));
    }
  }
  if (mediaType == 'video') {
    final XFile? cameraVideo =
        await picker.pickVideo(source: ImageSource.camera);
    if (cameraVideo != null) {
      // FFAppState().selectedmediapaths.add(cameraVideo.path);
      // FFAppState().selectedMediaTypes.add('video');
      final bytes = await cameraVideo.readAsBytes();
      print('in the pickMedia function returning $FFUploadedFile');

      files.add(FFUploadedFile(
        name: cameraVideo.name,
        bytes: bytes,
      ));
    }
  }
  return files;

  /// MODIFY CODE ONLY ABOVE THIS LINE
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
