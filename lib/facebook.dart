import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class Fbwebview extends StatefulWidget {
  const Fbwebview({super.key});

  @override
  State<Fbwebview> createState() => _FbwebviewState();
}

class _FbwebviewState extends State<Fbwebview> {
  var _controller = WebViewController();

  @override
  void initState() {
    super.initState();

    _controller = WebViewController();

    _controller.loadRequest(Uri.parse('https://duckduckgo.com/'));

    _controller.setJavaScriptMode(JavaScriptMode.unrestricted);
  }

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
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        body: SafeArea(child: WebViewWidget(controller: _controller)),
      ),
    );
  }
}
