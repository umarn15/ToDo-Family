import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ChipSwitch extends StatefulWidget {
  const ChipSwitch({super.key});

  @override
  State<ChipSwitch> createState() => _ChipSwitchState();
}

class _ChipSwitchState extends State<ChipSwitch> {
  bool isTapped= false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: CupertinoSwitch(value: isTapped, onChanged:(value){
              setState(() {
                isTapped= !isTapped;
              });
            },
            activeColor: Colors.lightGreen,
            trackColor: Colors.grey,),
          ),
          SizedBox(
            height: 80,
          ),
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Chip(label: Text('Hi',),
            backgroundColor: Colors.white,
            labelStyle: TextStyle(
              fontSize: 20,
              color: Colors.black,
            ),
            avatar: CircleAvatar(
              radius: 100,
              backgroundImage:NetworkImage('https://cdn-icons-png.flaticon.com/512/124/124010.png')
            ),),
          ),
        ],
      ),
    );
  }
}
