import 'package:flutter/material.dart';

class alert_dialog extends StatefulWidget {
  const alert_dialog({super.key});

  @override
  State<alert_dialog> createState() => _alert_dialogState();
}

class _alert_dialogState extends State<alert_dialog> {
  void LogOut(){
    showDialog(context: context, builder: (context){
      return AlertDialog(
        backgroundColor: Colors.grey,
        title: Text('Log Out',
          style: TextStyle(
            fontSize: 20,
          ),),
        content: Text('Are you sure you want to Log out?',
          style: TextStyle(
            fontSize: 20,
          ),),
        actions: [
          MaterialButton(onPressed: (){
            Navigator.pop(context);
          },
          child: Text('No',
          style: TextStyle(
            fontSize: 20,
          ),),),
          MaterialButton(onPressed: (){},
          child: Text('Yes', style: TextStyle(
      fontSize: 20,
      ),),),
        ],
      );
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.cyanAccent,
      body: Center(
        child: Hero(
          tag: 'Widget',
          child: MaterialButton(onPressed: LogOut,
          child: Padding(
            padding: EdgeInsets.all(8.0),
            child: Text('Log Out',
            style:TextStyle(
              fontSize: 30,
              color: Colors.black,
            ),),
          ),
          color: Colors.indigoAccent,),
        ),),
      appBar: AppBar(
        title: Text('Hello'),
        centerTitle: true,
      ),
    );
  }
}
