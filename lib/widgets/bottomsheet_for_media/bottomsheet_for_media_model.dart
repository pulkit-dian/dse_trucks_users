import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import 'bottomsheet_for_media_widget.dart' show BottomsheetForMediaWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class BottomsheetForMediaModel
    extends FlutterFlowModel<BottomsheetForMediaWidget> {
  ///  Local state fields for this component.

  List<FFUploadedFile> cameraMedia = [];
  void addToCameraMedia(FFUploadedFile item) => cameraMedia.add(item);
  void removeFromCameraMedia(FFUploadedFile item) => cameraMedia.remove(item);
  void removeAtIndexFromCameraMedia(int index) => cameraMedia.removeAt(index);
  void insertAtIndexInCameraMedia(int index, FFUploadedFile item) =>
      cameraMedia.insert(index, item);
  void updateCameraMediaAtIndex(int index, Function(FFUploadedFile) updateFn) =>
      cameraMedia[index] = updateFn(cameraMedia[index]);

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Custom Action - pickMedia] action in ListTile widget.
  List<FFUploadedFile>? cameraImage;
  // Stores action output result for [Custom Action - pickMedia] action in ListTile widget.
  List<FFUploadedFile>? cameraVideo;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
