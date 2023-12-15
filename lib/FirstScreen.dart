import 'package:flutter/material.dart';
import 'package:untitled/BabarAzam.dart';
import 'package:untitled/Player2.dart';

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
        title: Text('Player Data'),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(18.0, 18, 18, 10),
            child: Text('Players List:',
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold
              ),),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(8.0),
              child: ListView(
                children: [
                  GestureDetector(
                    onTap: (){
                      Navigator.of(context).push(MaterialPageRoute(builder: (context)=>
                      ScoreDataWidget()));
                    },
                      child: Card(
                        color: Colors.cyan[100],
                        child: Padding(
                          padding: EdgeInsets.all(12.0),
                          child: Text('Babar Azam',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold
                          ),),
                        ),
                      )),
                  GestureDetector(
                      onTap: (){
                        Navigator.of(context).push(MaterialPageRoute(builder: (context)=>
                        player2()));
                      },
                      child: Card(
                        color: Colors.cyan[100],
                        child: Padding(
                          padding: EdgeInsets.all(12.0),
                          child: Text('Virat Kohli',
                            style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold
                            ),),
                        ),
                      )),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
