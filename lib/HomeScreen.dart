import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Testing'),
      ),
      body: WebView(
        initialUrl: 'https://www.eventfinda.co.nz/whatson/events/new-zealand',
        onWebViewCreated: (WebViewController webViewController) {
          // You can use the controller to load HTML data
          webViewController.loadUrl('https://www.eventfinda.co.nz/whatson/events/new-zealand');
        },
      ),
    );
  }
}


