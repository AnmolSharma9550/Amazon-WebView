import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViewPage extends StatefulWidget {
  const WebViewPage({super.key});

  @override
  State<WebViewPage> createState() => _WebViewPageState();
}

class _WebViewPageState extends State<WebViewPage> {
  late WebViewController _controller;

  @override
  void initState() {
    super.initState();
    // Initialize the WebViewController
    _controller = WebViewController();

    // Load the initial URL
    _controller.loadRequest(Uri.parse('https://www.amazon.in/'));

    // Set JavaScript mode
    _controller.setJavaScriptMode(JavaScriptMode.unrestricted);
  }

  // Handle back button press to navigate in the WebView
  Future<bool> _onWillPop() async {
    if (await _controller.canGoBack()) {
      // If WebView can go back, navigate back within the WebView
      _controller.goBack();
      return Future.value(false); // Prevent the default back action
    }
    return Future.value(true); // Allow the default back action
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: WillPopScope(
          onWillPop: _onWillPop, // Handle back press from device
          child: WebViewWidget(
            controller: _controller,
          ),
        ),
      ),
    );
  }
}
