import 'package:flutter/material.dart';

class Practice extends StatefulWidget {
  const Practice({super.key});

  @override
  State<Practice> createState() => _PracticeState();
}

class _PracticeState extends State<Practice> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Music App',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontStyle: FontStyle.italic,
              ),),
              Center(
                child: Icon(Icons.music_note,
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
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            height: 70,
            width: 383,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [Colors.deepPurple,Colors.cyan,
              Colors.blueGrey]),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Icon(Icons.home,
                    size: 25,),
                    Text('Home',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),),
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Icon(Icons.search,
                    size: 25,),
                    Text('Search',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ), ),
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Icon(Icons.my_library_music,
                    size: 25,),
                    Text('Library',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),),
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Icon(Icons.person,
                    size: 25,),
                    Text('Account',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ), ),
                  ],
                )
              ],
            ),
          ),
          Expanded(child: Align(
          alignment: FractionalOffset.bottomCenter,
            child:Padding(padding:
            EdgeInsets.fromLTRB(10, 10, 10, 10)) ,
          ),
          ),
        ]),
      backgroundColor: Colors.cyan,
      drawer: Drawer(
          child: Column(
              children: [ DrawerHeader( decoration: BoxDecoration(
                color: Colors.black54,
              ),
                child: Column (
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children:
                  [ Center(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text('Sign In',
                        style: TextStyle(
                          fontSize: 25,
                          color: Colors.white,
                        ),),
                    ),
                  ),
                    Text(
                      'Having Problems? Click Here!',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),),
                  ], ),
              ),

                ListTile(
                  onTap: (){
                    print('Home Screen');
                  },
                  leading: Icon(Icons.home,
                      color: Colors.black),
                  title: Text('Home',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.black,
                    ),),
                ),
                ListTile(
                  onTap: (){
                    print('Search Bar');
                  },
                  leading: Icon(Icons.search,
                    color: Colors.black,),
                  title: Text('Search',
                    style: TextStyle(
                        fontSize: 20,
                        color: Colors.black),
                  ),
                ),
                ListTile(
                  onTap: (){
                    print('Settings');
                  },
                  leading: Icon(Icons.settings,
                      color: Colors.black),
                  title: Text('Settings',style: TextStyle(
                    fontSize: 20,
                    color: Colors.black,
                  ),),

                ),
                ListTile(
                  onTap:(){
                    print('Log Out');
                  },
                  leading: Icon(Icons.logout,
                      color: Colors.black),
                  title: Text('Log Out',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                    ),),
                ),  ]
          ),
          backgroundColor: Colors.cyan),

    );
  }
}
