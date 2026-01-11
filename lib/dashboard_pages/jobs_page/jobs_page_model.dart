import '/auth/custom_auth/auth_util.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/widgets/dashboard_bottom_nav_bar/dashboard_bottom_nav_bar_widget.dart';
import 'dart:async';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/index.dart';
import 'jobs_page_widget.dart' show JobsPageWidget;
import 'package:flutter/material.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class JobsPageModel extends FlutterFlowModel<JobsPageWidget> {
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
