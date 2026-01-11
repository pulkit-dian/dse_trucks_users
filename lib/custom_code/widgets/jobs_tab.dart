// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:collection';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:shared_preferences/shared_preferences.dart';

class JobsTab extends StatefulWidget {
  final Future<void> Function(bool?)? onLogout;
  final double? width;
  final double? height;

  const JobsTab({super.key, this.onLogout, this.height, this.width});

  @override
  State<JobsTab> createState() => _JobsTabState();
}

class _JobsTabState extends State<JobsTab> {
  final String urlJobsWebsite =
      'https://appprod.dsetrucks.com.au:7810/TMSDriver/Jobs';
  bool _isLoading = true;
  String? _userToken;
  InAppWebViewController? _webViewController;

  // Define the settings for the WebView
  final InAppWebViewSettings _settings = InAppWebViewSettings(
    isInspectable: true,
    allowsInlineMediaPlayback: true,
    useHybridComposition: true,
    userAgent: "Mozilla/5.0 (Linux; Android 13; Mobile) "
        "AppleWebKit/537.36 (KHTML, like Gecko) "
        "Chrome/120.0.0.0 Mobile Safari/537.36",
  );

  @override
  void initState() {
    super.initState();
    _fetchToken();
  }

  // NEW: Implement dispose to clean up the JavaScript interval
  @override
  void dispose() {
    // Execute JavaScript to clear the interval when the widget is disposed
    _webViewController?.evaluateJavascript(
      source:
          "if (window.flutterLogoutCheckInterval) { clearInterval(window.flutterLogoutCheckInterval); }",
    );
    super.dispose();
  }

  Future<void> _fetchToken() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('UserSession') ?? '';
    setState(() {
      debugPrint("Token: $token");
      _userToken = token;
    });
  }

  @override
  Widget build(BuildContext context) {
    // If token is not yet ready, show loader
    if (_userToken == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    // UPDATED: JavaScript with reload and interval management
    final String injectionSource = """
    (function() {
        try {
            var currentToken = window.localStorage.getItem('UserSession');
            var requiredToken = '$_userToken';

            // Check if the token needs to be updated. If so, set it and reload.
            if (currentToken !== requiredToken) {
                window.localStorage.setItem('UserSession', requiredToken);
                console.log("Token Injected via InAppWebView UserScript. Reloading...");
                window.location.reload();
            } else {
                console.log("Token verified. No reload needed.");
            }

            // To avoid creating multiple intervals, clear any previous one.
            if (window.flutterLogoutCheckInterval) {
                clearInterval(window.flutterLogoutCheckInterval);
            }

            // Set up an interval to check for logout redirection. Store the interval ID.
            window.flutterLogoutCheckInterval = setInterval(function() {
                try {
                    // If the user is redirected to the login page, they have been logged out.
                    if (window.location.href.includes('/TMSDriver/Login')) {
                        // Notify the Flutter app about the logout event.
                        window.flutter_inappwebview.callHandler('LogoutHandler', 'LOGOUT_DETECTED');
                        // Stop the interval check once logout is detected to prevent multiple calls.
                        clearInterval(window.flutterLogoutCheckInterval);
                    }
                } catch (err) {
                    console.error("Error in logout detection interval: " + err);
                }
            }, 500); // Check every 500 milliseconds.

        } catch (e) {
            console.error("Error during initial script injection: " + e);
        }
    })();
    """;

    return SafeArea(
      bottom: true,
      child: Scaffold(
        body: Stack(
          children: [
            InAppWebView(
              initialUrlRequest: URLRequest(url: WebUri(urlJobsWebsite)),
              initialSettings: _settings,
              initialUserScripts: UnmodifiableListView<UserScript>([
                UserScript(
                  source: injectionSource,
                  injectionTime: UserScriptInjectionTime.AT_DOCUMENT_START,
                ),
              ]),
              onWebViewCreated: (controller) {
                // NEW: Store the controller for later use (e.g., in dispose)
                _webViewController = controller;
                controller.addJavaScriptHandler(
                  handlerName: 'LogoutHandler',
                  callback: (args) {
                    if (args.isNotEmpty && args[0] == 'LOGOUT_DETECTED') {
                      if (widget.onLogout != null) {
                        widget.onLogout!(true);
                      } else {
                        // Fallback if no callback provided
                        debugPrint("Logout detected but no callback provided.");
                      }
                    }
                  },
                );
              },
              onLoadStart: (controller, url) {
                setState(() => _isLoading = true);
              },
              onLoadStop: (controller, url) async {
                setState(() => _isLoading = false);
              },
              onProgressChanged: (controller, progress) {
                if (progress == 100) {
                  setState(() => _isLoading = false);
                }
              },
              onReceivedError: (controller, request, error) {
                if (request.isForMainFrame ?? true) {
                  Future.delayed(const Duration(seconds: 2), () {
                    if (mounted) controller.reload();
                  });
                }
              },
              onReceivedHttpError: (controller, request, error) {
                if (request.url.toString() == urlJobsWebsite) {
                  Future.delayed(const Duration(seconds: 2), () {
                    if (mounted) controller.reload();
                  });
                }
              },
            ),
            if (_isLoading)
              Container(
                color: Colors.white, // Opaque loader
                child: const Center(child: CircularProgressIndicator()),
              ),
          ],
        ),
      ),
    );
  }
}
