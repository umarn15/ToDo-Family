import 'package:flutter/material.dart';

class container2 extends StatefulWidget {
  const container2({super.key});

  @override
  State<container2> createState() => _container2State();
}

class _container2State extends State<container2> {
  @override
  Widget build(BuildContext context) {
    return Material(
    child: Center(
    child: Container(
    padding: EdgeInsets.fromLTRB(18, 15, 0, 0),
    height: 150,
    width: 346,
    decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(20),
    color: Colors.white,
    border: Border.all(
    color: Colors.grey
    ),
    ),
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    Row(
    children: [
    Text('Grace Aroma',
    style:TextStyle(
    fontSize: 18
    ),),
    SizedBox(
    width: 172,
    ),
    Text('7d',
    style:TextStyle(
    fontSize: 18
    ),),
    ],
    ),
    SizedBox(
    height: 8,
    ),
    Text('New capmain review',
    style:TextStyle(
    fontSize: 21,
    fontWeight: FontWeight.bold,
    ),),
    SizedBox(
    height: 26,
    ),
    Row(
    children: [
    Icon(Icons.warning),
    SizedBox(
    width: 8,
    ),
    Text('Deadline is tomorrow',
    style:TextStyle(
    fontSize: 20
    ),),
    ],
    )
    ],
    ),
    ),
    ),
    );
    }
    }

