import 'package:flutter/material.dart';
import 'package:untitled/2nd%20Folder/Builder.dart';
import 'package:untitled/2nd%20Folder/Contacts.dart';
import 'package:untitled/2nd%20Folder/SecondScreen.dart';
import 'package:untitled/2nd%20Folder/ThirdScreen.dart';

class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text('First Screen'),
        centerTitle: true,
        actions: [
          IconButton(onPressed: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context)
            =>SecondScreen() ));
          }, icon: Icon(Icons.message),
          iconSize: 25,),
          IconButton(onPressed: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context)
            =>ThirdScreen()));
          }, icon: Icon(Icons.add_a_photo),
            iconSize: 25,
          ),
         IconButton(onPressed: (){
         Navigator.of(context).push(MaterialPageRoute(builder: (context)=>
          Builder1()));
        }, icon: Icon(Icons.call))
        ],
      ),
        backgroundColor: Colors.blueGrey,
    );
  }
}



