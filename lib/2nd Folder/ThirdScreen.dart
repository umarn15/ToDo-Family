import 'package:flutter/material.dart';

class ThirdScreen extends StatefulWidget {
  const ThirdScreen({super.key});

  @override
  State<ThirdScreen> createState() => _ThirdScreenState();
}

class _ThirdScreenState extends State<ThirdScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Third Screen'),
        centerTitle: true,
        backgroundColor: Colors.brown,
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Add a photo',style: TextStyle(
              fontSize: 30,
              color: Colors.white54,
            ),),
            Icon(Icons.add_a_photo,
            size: 25,)
          ],
        ),
      ),
      backgroundColor: Colors.black,
    );
  }
}

