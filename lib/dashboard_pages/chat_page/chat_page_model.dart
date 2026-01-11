import '/auth/custom_auth/auth_util.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/widgets/dashboard_bottom_nav_bar/dashboard_bottom_nav_bar_widget.dart';
import 'dart:async';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/index.dart';
import 'chat_page_widget.dart' show ChatPageWidget;
import 'package:flutter/material.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ChatPageModel extends FlutterFlowModel<ChatPageWidget> {
  ///  Local state fields for this page.

  List<FFUploadedFile> userMedia = [];
  void addToUserMedia(FFUploadedFile item) => userMedia.add(item);
  void removeFromUserMedia(FFUploadedFile item) => userMedia.remove(item);
  void removeAtIndexFromUserMedia(int index) => userMedia.removeAt(index);
  void insertAtIndexInUserMedia(int index, FFUploadedFile item) =>
      userMedia.insert(index, item);
  void updateUserMediaAtIndex(int index, Function(FFUploadedFile) updateFn) =>
      userMedia[index] = updateFn(userMedia[index]);

  ///  State fields for stateful widgets in this page.

  // Model for DashboardBottomNavBar component.
  late DashboardBottomNavBarModel dashboardBottomNavBarModel;

  @override
  void initState(BuildContext context) {
    dashboardBottomNavBarModel =
        createModel(context, () => DashboardBottomNavBarModel());
  }

  @override
  void dispose() {
    dashboardBottomNavBarModel.dispose();
  }
}
