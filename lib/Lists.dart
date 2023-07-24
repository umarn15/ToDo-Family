import 'dart:convert';

import 'package:flutter/material.dart';

class MyLists extends StatelessWidget {
  final String word;
  const MyLists({super.key, required this.word});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      width: 100,
      margin: EdgeInsets.all(4),
      color: Colors.teal,
      child: Center(
          child: Text(word)),
    );
  }
}
