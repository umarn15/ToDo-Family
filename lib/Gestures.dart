import 'package:flutter/material.dart';

class Gestures extends StatefulWidget {
  const Gestures({super.key});

  @override
  State<Gestures> createState() => _GesturesState();
}

class _GesturesState extends State<Gestures> {
  int taps = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Colors.indigo[300],
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 270,
              width: 380,
           child: Center(
             child: Text(' Double Tapped $taps times ',
              style: TextStyle(
                fontSize: 25,
              ),),
           ),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              shape: BoxShape.circle
            ),),
            GestureDetector(
              onDoubleTap: (){
                setState(() {
                  taps++;
                });
              },
           child: Container(
             margin: EdgeInsets.all(36),
             height: 60,
             width: 110,
             decoration: BoxDecoration(
               color: Colors.blue[900],
               borderRadius: BorderRadius.circular(12),
             ),
             child: Center(child: Text('Double Tap',
             style: TextStyle(
               fontSize: 20,
               fontWeight: FontWeight.bold
             ),)),
           ), ),
            GestureDetector(
              onTap: (){
                setState(() {
                  taps--;
                });
              },
              child: Container(
                child: Center(child: Text('Undo',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),)),
                decoration: BoxDecoration(
                  color: Colors.blue[900],
                  borderRadius: BorderRadius.circular(12),
                ),
                height:60,
                width: 80,
              ),
            )
          ],
        ),
      ),
      appBar: AppBar(
        title: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Gesture Detector',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontStyle: FontStyle.italic,
                ),),
              Center(
                child: Icon(Icons.gesture,
                  size: 25,),
              ),
            ],
          ),
        ),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: BoxDecoration(
              gradient: LinearGradient(colors: [Colors.indigo, Colors.black])
          ),
        ),
        actions: [
          IconButton(onPressed: (){}, icon: Icon(Icons.search,))
        ],
      ),
    );
  }
}
