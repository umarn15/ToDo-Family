import 'package:flutter/material.dart';

import 'container.dart';
import 'container2.dart';

class UI extends StatefulWidget {
  const UI({super.key});

  @override
  State<UI> createState() => _UIState();
}

class _UIState extends State<UI> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey[300],
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(15, 20, 08, 0),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 25,
                      backgroundImage: NetworkImage('https://images.unsplash.com/photo-1508214751196-bcfd4ca60f91?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=870&q=80'),
                    ),
                    SizedBox(
                      width: 12,
                    ),
                    Text('Hi, Kira!',
                      style: TextStyle(
                        fontSize: 20,
                      ),),
                    SizedBox(
                      width: 186,
                    ),
                    Icon(Icons.notification_add,
                      size: 30,),
                  ],
                ),
              ),
              SizedBox(
                height: 26,
              ),
              Padding(
                padding:EdgeInsets.fromLTRB(24,0, 08, 0),
                child: Text('Tasks for today:',
                  style:TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),),
              ),
              SizedBox(
                height: 10,
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(24, 0, 08, 0),
                child: Row(
                  children: [
                    Icon(Icons.star,
                      color: Colors.yellow[700],),
                    SizedBox(width: 6,),
                    Text('5 available',
                      style: TextStyle(
                        fontSize: 18,
                      ),),
                  ],
                ),
              ),
              SizedBox(
                height: 24,
              ),
              Container(
                padding: EdgeInsets.fromLTRB(18, 0, 10, 0),
                height: 55,
                margin: EdgeInsets.fromLTRB(24, 0, 24, 0),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8)
                ),
                child: TextField(
                  textAlignVertical: TextAlignVertical.center,
                  decoration: InputDecoration(
                      suffixIcon: Padding(
                        padding: EdgeInsets.fromLTRB(0, 6, 0,0),
                        child: Icon(Icons.search),
                      ),
                      hintText: 'Search',
                      border: InputBorder.none
                  ),
                ),
              ),
              SizedBox(
                height: 26,
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(24, 0, 18, 0),
                child: Row(
                  children: [
                    Text('Last connections',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),),
                    SizedBox(
                      width: 120,
                    ),
                    Text('See all',
                      style: TextStyle(
                          fontSize: 16
                      ),)
                  ],
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(24,0, 0, 0),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundImage: NetworkImage('https://images.unsplash.com/photo-1524666041070-9d87656c25bb?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8bWFsZXxlbnwwfHwwfHx8MA%3D%3D&w=1000&q=80'),
                    ),
                    SizedBox(
                      width: 8,
                    ),
                    CircleAvatar(
                      radius: 28,
                      backgroundImage: NetworkImage('https://images.unsplash.com/photo-1525134479668-1bee5c7c6845?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8OHx8cmFuZG9tJTIwcGVvcGxlfGVufDB8fDB8fHww&w=1000&q=80'),
                    ),
                    SizedBox(
                      width: 8,
                    ),
                    CircleAvatar(
                      radius: 28,
                      backgroundImage: NetworkImage('https://images.unsplash.com/photo-1530268729831-4b0b9e170218?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=870&q=80'),
                    ),
                    SizedBox(
                      width: 8,
                    ),
                    CircleAvatar(
                      radius: 28,
                      backgroundImage: NetworkImage('https://images.unsplash.com/photo-1583864697784-a0efc8379f70?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTZ8fG1hbGV8ZW58MHx8MHx8fDA%3D&w=1000&q=80'),
                    ),
                    SizedBox(
                      width: 12,
                    ),
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.grey[350],
                      child: Center(child: Text('+5',
                        style: TextStyle(
                            color: Colors.black
                        ),)),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 24,
              ),
              Container(
                  padding: EdgeInsets.fromLTRB(18, 0, 0, 0),
                  height: 500,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(topRight: Radius.circular(30),
                          topLeft: Radius.circular(30)),
                      color: Colors.white
                  ),
                  child:
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 24,
                      ),
                      Row(
                        children: [
                          Text('Active Projects',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 22,
                            ),
                          ),
                          SizedBox(
                            width: 138,
                          ),
                          Text('See all',
                            style:TextStyle(
                                fontSize: 16
                            ),)
                        ],
                      ),
                      SizedBox(
                        height: 24,
                      ),
                      Padding(
                        padding: EdgeInsets.fromLTRB(0, 0, 0, 8),
                        child: Row(
                          children: [
                            container(),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          container2(),
                        ],
                      ),
                    ],
                  )
              ),
            ],
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            iconSize: 28,
            showUnselectedLabels: false,
            showSelectedLabels: false,
            items: [
              BottomNavigationBarItem(icon:
            Icon(Icons.home,
         size: 30,
         color: Colors.black,),
              label: ''),
         BottomNavigationBarItem(icon:
              Icon(Icons.folder_copy,
                color: Colors.black,),
                  label: ''),
              BottomNavigationBarItem(icon:
              Icon(Icons.chat_bubble,
                color: Colors.black,),
                  label: ''),
              BottomNavigationBarItem(icon:
              Icon(Icons.task_sharp,
                color: Colors.black,),
                  label: ''),
            ]),


      ),
    );
  }
}
