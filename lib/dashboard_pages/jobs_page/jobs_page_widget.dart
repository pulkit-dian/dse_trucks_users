import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/widgets/dashboard_bottom_nav_bar/dashboard_bottom_nav_bar_widget.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'jobs_page_model.dart';
export 'jobs_page_model.dart';

class JobsPageWidget extends StatefulWidget {
  const JobsPageWidget({super.key});

  static String routeName = 'JobsPage';
  static String routePath = '/jobsPage';

  @override
  State<JobsPageWidget> createState() => _JobsPageWidgetState();
}

class _JobsPageWidgetState extends State<JobsPageWidget> {
  late JobsPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => JobsPageModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      if (FFAppState().navigatetochatPage) {
        context.pushNamed(ChatPageWidget.routeName);

        return;
      } else {
        return;
      }
    });
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              custom_widgets.JobsTab(
                width: MediaQuery.sizeOf(context).width,
                onLogout: (trigger) async {},
              ),
              Align(
                alignment: AlignmentDirectional(0.0, 1.0),
                child: wrapWithModel(
                  model: _model.dashboardBottomNavBarModel,
                  updateCallback: () => safeSetState(() {}),
                  child: DashboardBottomNavBarWidget(
                    selectedPageIndex: 0,
                    isHidden: false,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
