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

import 'dart:developer' as dev;
import 'dart:math';

import 'dart:typed_data';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:path/path.dart' as p;

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
Future<List<String>?> insertImgSupabase(
    String? userid, List<FFUploadedFile>? files) async {
  String? publicUrl;
  List<String> publicUrls = [];

  final superbase = Supabase.instance.client;
  if (files != null && files.isNotEmpty) {
    print("in the file is not null condition $files");
    for (final file in files) {
      print("in the file loop");
      int rndmnumber = Random().nextInt(9999);
      final String extension = p.extension(file.name ?? '');
      final fileName = "chat/$userid/$rndmnumber$extension";
      final Uint8List? bytes = file.bytes;
      String contentType = 'application/octet-stream';
      if (extension == '.jpg' || extension == '.jpeg') {
        contentType = 'image/jpeg';
      } else if (extension == '.png') {
        contentType = 'image/png';
      } else if (extension == '.mp4') {
        contentType = 'video/mp4';
      } else if (extension == '.mov' || extension == '.MOV') {
        contentType = 'video/quicktime';
      }

      try {
        print('in the try block of uplaod image');
        if (bytes == null) return [];
        print('making sure bytes are not null');
        await superbase.storage.from('DSE_trucks_driver_app').uploadBinary(
              fileName,
              bytes,
              fileOptions: FileOptions(
                contentType: contentType, // change if png
                upsert: false,
              ),
            );
        publicUrl = superbase.storage
            .from('DSE_trucks_driver_app')
            .getPublicUrl(fileName);
        print("public url is $publicUrl");
        publicUrls.add(publicUrl);
      } catch (e) {
        debugPrint('Upload failed: $e');
        return [];
      }
    }
  } else {
    print('no file found');
    return [];
  }
  print('RETURNING FROM ACTION: $publicUrl');
  dev.log(publicUrl ?? 'returning empty string');
  return publicUrls;
}
