import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class DigiLockerScreen extends StatefulWidget {
  @override
  _DigiLockerScreenState createState() => _DigiLockerScreenState();
}

class _DigiLockerScreenState extends State<DigiLockerScreen> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse("https://digilocker.gov.in/"));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('DigiLocker')),
      body: WebViewWidget(controller: _controller),
    );
  }
}
