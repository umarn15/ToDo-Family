import 'package:flutter/material.dart';
import 'package:untitled/2nd%20Folder/ThirdScreen.dart';

class SecondScreen extends StatefulWidget {
  const SecondScreen({super.key});

  @override
  State<SecondScreen> createState() => _SecondScreenState();
}

class _SecondScreenState extends State<SecondScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Messages'),
        centerTitle: true,
        backgroundColor: Colors.black54,
        actions: [
          IconButton(onPressed: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context)
            =>ThirdScreen()));
          }, icon: Icon(Icons.add_a_photo))
        ],
      ),
      backgroundColor: Colors.tealAccent,
      body: Row(
        children: [
          Expanded(
            child: Container(
              height: 100,
              width: 480,
              margin: EdgeInsets.fromLTRB(4, 8, 12, 04),
              padding: EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.black,
                shape: BoxShape.rectangle,
              ),
              child: Row(
                children: [
                  Container(
                    height: 2000,
                    width: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(image: NetworkImage('https://upload.wikimedia.org/wikipedia/commons/1/18/Mark_Zuckerberg_F8_2019_Keynote_%2832830578717%29_%28cropped%29.jpg'),
                      fit: BoxFit.fill)
                    ),
                  ),
                  Text('Hello',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                  ),),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
