import 'package:flutter/material.dart';

class Tabs extends StatefulWidget {
  const Tabs({super.key});

  @override
  State<Tabs> createState() => _TabsState();
}

class _TabsState extends State<Tabs> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text('TabBar'),
          centerTitle: true,
        ),
        body: Column(
          children: [
           TabBar(tabs: [
             Tab(
               icon: Icon(Icons.home,
               color: Colors.black,),
             ),
             Tab(icon: Icon(Icons.search,
             color: Colors.black,),),
             Tab(icon: Icon(Icons.person,
             color: Colors.black,),)
           ]),
            Expanded(
              child: TabBarView(children: [
                Container(
                  color: Colors.deepOrange,
                  child: Center(child: Text('1st Tab',style: TextStyle(
                    fontSize: 30,
                    color: Colors.black
                  ),),),
                ),
                Container(
                  color: Colors.lightBlueAccent,
                  child: Center(child: Text('2nd Tab',style: TextStyle(
                      fontSize: 30,
                      color: Colors.black
                  ),),),
                ),
                Container(
                  color: Colors.grey,
                  child: Center(child: Text('3rd Tab',style: TextStyle(
                      fontSize: 30,
                      color: Colors.black
                  ),),),
                ),
              ]),
            )
          ],
        ),
      ),
    );
  }
}
