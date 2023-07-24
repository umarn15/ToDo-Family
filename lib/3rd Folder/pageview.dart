import 'package:flutter/material.dart';
import 'package:untitled/2nd%20Folder/Builder.dart';
import 'package:untitled/3rd%20Folder/Tabs.dart';
import 'package:untitled/3rd%20Folder/textfield.dart';
import 'package:untitled/Gestures.dart';

class pageview extends StatefulWidget {
  const pageview({super.key});

  @override
  State<pageview> createState() => _pageviewState();
}

class _pageviewState extends State<pageview> {
  final pagecontroller= PageController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: pagecontroller,
        scrollDirection: Axis.vertical,
        children: [
          Gestures(),
          textfield(),
          Tabs(),
        ],
      ),
    );
  }
}

