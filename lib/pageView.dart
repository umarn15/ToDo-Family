import 'package:flutter/material.dart';
import 'package:untitled/HomeScreen.dart';
import 'package:untitled/SecondWebsite.dart';
import 'package:untitled/ThirdWebsite.dart';

class pageView extends StatefulWidget {
  const pageView({super.key});

  @override
  State<pageView> createState() => _pageViewState();
}

class _pageViewState extends State<pageView> {

  PageController controller= PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: controller,
        children: [
          MyHomePage(),
          SecondWeb(),
          ThirdWeb(),
        ],
      ),
    );
  }
}