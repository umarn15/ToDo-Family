//import 'dart:js_util';
import 'package:flutter/material.dart';

class Sliver extends StatefulWidget {
  const Sliver({super.key});

  @override
  State<Sliver> createState() => _SliverState();
}

class _SliverState extends State<Sliver> {
  bool tap= true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            stretch: true,
            title: Text("Sliver AppBar"),
            centerTitle: true,
            automaticallyImplyLeading: false,
            leading: Icon(Icons.menu),
            actions: [
              IconButton(onPressed: (){}, icon: Icon(Icons.search))
            ],
            backgroundColor: Colors.teal,
            expandedHeight: 220,
            flexibleSpace: FlexibleSpaceBar(
              background: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.fromLTRB(6, 0, 0, 0),
                    child: Text('Muhammad Umar',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 25,
                    ),),
                  ),
                  Container(
                    height: 28,
                    width: 140,
                    margin: EdgeInsets.all(06),
                    decoration: BoxDecoration(
                      color: Colors.white54,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Row(
                      children: [
                        Text('0342-2628676',
                        style: TextStyle(
                          fontSize: 17,
                        ),),
                        Icon(Icons.phone_android)
                      ],
                    ),
                  ),
                ],
              ),
           
    ),),
          SliverToBoxAdapter(
            child: Column(
              children: [
                Container(
                  height: 130,
                  width: 600,
                  margin: EdgeInsets.fromLTRB(12, 10, 12, 12),
                  color: Colors.blue,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding:EdgeInsets.fromLTRB(08, 10, 08, 04),
                        child: Text('Mobile Balance',
                        style: TextStyle(
                          fontSize: 25,
                        ),),
                      ),
                      Padding(
                        padding:EdgeInsets.fromLTRB(8, 00, 02, 04) ,
                        child: Text('Rs 80.23',
                          style: TextStyle(
                              fontSize: 25,),),
                      ),
                      Padding(
                        padding: EdgeInsets.fromLTRB(8, 0, 8, 8),
                        child: Text('Expires on 5th July 2024',
                        style: TextStyle(
                          fontSize: 18,
                          fontStyle: FontStyle.italic,
                        ),),
                      ),],
                  ),
                ),
          Container(
           height: 110,
           width: 600,
           margin: EdgeInsets.fromLTRB(12, 04, 12, 12),
           color: Colors.blue,
           child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          Padding(
          padding:EdgeInsets.fromLTRB(08, 10, 08, 04),
          child: Text('Internet',
          style: TextStyle(
          fontSize: 25,
         ),),
         ),
         Padding(
       padding:EdgeInsets.fromLTRB(8, 00, 02, 04) ,
         child: Text('2000 Mbs',
       style: TextStyle(
      fontSize: 25,),),
    ),
              ],
            ),

          ),
      Container(
    height: 110,
    width: 600,
    margin: EdgeInsets.fromLTRB(12, 04, 12, 12),
    color: Colors.blue,
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
       Padding(
    padding:EdgeInsets.fromLTRB(08, 10, 08, 04),
    child: Text('Minutes Remaining',
    style: TextStyle(
    fontSize: 25,
    ),),
    ),
      Padding(
    padding:EdgeInsets.fromLTRB(8, 00, 02, 04) ,
    child: Text('1000 mins',
    style: TextStyle(
    fontSize: 25,),),
    ),
       ],
      ), ),
                Container(
                  height: 110,
                  width: 600,
                  margin: EdgeInsets.fromLTRB(12, 04, 12, 12),
                  color: Colors.blue,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding:EdgeInsets.fromLTRB(08, 10, 08, 04),
                        child: Text('SMS Remaining',
                          style: TextStyle(
                            fontSize: 25,
                          ),),
                      ),
                      Padding(
                        padding:EdgeInsets.fromLTRB(8, 00, 02, 04) ,
                        child: Text('2500 SMS',
                          style: TextStyle(
                            fontSize: 25,),),
                      ),
                    ],
                  ), ),
                Container(
                  height: 110,
                  width: 600,
                  margin: EdgeInsets.fromLTRB(12, 04, 12, 12),
                  color: Colors.blue,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding:EdgeInsets.fromLTRB(08, 10, 08, 04),
                        child: Text('Social',
                          style: TextStyle(
                            fontSize: 25,
                          ),),
                      ),
                      Padding(
                        padding:EdgeInsets.fromLTRB(8, 00, 02, 04) ,
                        child: Text('1500 Mbs',
                          style: TextStyle(
                            fontSize: 25,),),
                      ),
                    ],
                  ), ),
                Container(
                  height: 110,
                  width: 600,
                  margin: EdgeInsets.fromLTRB(12, 04, 12, 12),
                  color: Colors.blue,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding:EdgeInsets.fromLTRB(08, 10, 08, 04),
                        child: Text('Other Network',
                          style: TextStyle(
                            fontSize: 25,
                          ),),
                      ),
                      Padding(
                        padding:EdgeInsets.fromLTRB(8, 00, 02, 04) ,
                        child: Text('200 mins',
                          style: TextStyle(
                            fontSize: 25,),),
                      ),
                    ],
                  ), ),
                Container(
                  height: 110,
                  width: 600,
                  margin: EdgeInsets.fromLTRB(12, 04, 12, 12),
                  color: Colors.blue,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding:EdgeInsets.fromLTRB(08, 10, 08, 04),
                        child: Text('WhatsApp',
                          style: TextStyle(
                            fontSize: 25,
                          ),),
                      ),
                      Padding(
                        padding:EdgeInsets.fromLTRB(8, 00, 02, 04) ,
                        child: Text('4000 Mbs',
                          style: TextStyle(
                            fontSize: 25,),),
                      ),
                    ],
                  ), ),
                Container(
                  height: 110,
                  width: 600,
                  margin: EdgeInsets.fromLTRB(12, 04, 12, 12),
                  color: Colors.blue,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding:EdgeInsets.fromLTRB(08, 10, 08, 04),
                        child: Text('Youtube',
                          style: TextStyle(
                            fontSize: 25,
                          ),),
                      ),
                      Padding(
                        padding:EdgeInsets.fromLTRB(8, 00, 02, 04) ,
                        child: Text('250 Mbs',
                          style: TextStyle(
                            fontSize: 25,),),
                      ),
                    ],
                  ), ),
              ], ),
          ),],),

        );
  }
}

