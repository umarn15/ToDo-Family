import 'package:flutter/material.dart';

class Rough extends StatefulWidget {
  const Rough({super.key});

  @override
  State<Rough> createState() => _RoughState();
}

class _RoughState extends State<Rough> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('ok'),
          SizedBox(
            height: 30,
          ),
          Text('man'),
          SizedBox(
            height: 20,
          ),
          Row(
            children: [
              Text('djqwoei'),
              SizedBox(width: 300,),
              Text('dwejq')
            ],
          ),
          SizedBox(
            height: 30,
          ),
          Text('NO'),
          SizedBox(
            height: 40,
          ),
          Row(
            children: [
              Text('djqwoei'),
              SizedBox(width: 300,),
              Text('dwejq')
            ],
          ),
        ],
      ),
    );
  }
}
