import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class textfield extends StatefulWidget {
  const textfield({super.key});

  @override
  State<textfield> createState() => _textfieldState();
}

class _textfieldState extends State<textfield> {
  final textcontroller= TextEditingController();
  String userinput= '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              margin: EdgeInsets.all(80),
              child: Center(
                child: Text(userinput,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                ),),
              ),
            ),
            Container(
              margin: EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.grey[400],
                borderRadius: BorderRadius.circular(18),
              ),
              child: TextField(
                controller: textcontroller,
                decoration: InputDecoration(
                  hintText: 'Search',
                  prefixIcon: Icon(Icons.search),
                  suffixIcon: IconButton(onPressed: (){
                    textcontroller.clear();
                  }, icon: Icon(Icons.clear)),
                  border: InputBorder.none,
                ),
              ),
            ),
            MaterialButton(onPressed: (){
             setState(() {
               userinput= textcontroller.text;
             }); },
           child: Icon(Icons.search,),
            color: Colors.blue,),

          ],
        ),
      ),
      appBar: AppBar(
        title: Text('Text Field',
        style: TextStyle(
          color: Colors.black
        ),),
        backgroundColor: Colors.cyan,
        centerTitle: true,
      ),
      backgroundColor: Colors.black,
    );
  }
}
