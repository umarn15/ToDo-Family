import 'package:flutter/material.dart';

class Loading extends StatefulWidget {
  const Loading({super.key});

  @override
  State<Loading> createState() => _LoadingState();
}

class _LoadingState extends State<Loading> {
  bool loading=true;
  @override
  void initState() {
    Future.delayed(Duration(seconds: 5),(){
      setState(() {
        loading=false;
      });
    });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: loading? Center(child:
        CircularProgressIndicator(),):
          Center(
          child: ElevatedButton(onPressed: (){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(action:
            SnackBarAction(label: 'Retry', onPressed:(){}),
            content: Text('Check your Internet connection')
            ),);
        }, child: Padding(
          padding: EdgeInsets.all(8.0),
          child: Text('Snackbar',
          style: TextStyle(
            fontSize: 25,
            color: Colors.black
          ),),
        ))
      ),
    );
  }
}
