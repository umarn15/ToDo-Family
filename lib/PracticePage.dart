import 'package:flutter/material.dart';

class PracticePage extends StatefulWidget {
  const PracticePage({super.key});

  @override
  State<PracticePage> createState() => _PracticePageState();
}

class _PracticePageState extends State<PracticePage> {
  int myIndex= 0;
  bool tap=true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Hello'),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: BoxDecoration(
              gradient: LinearGradient(colors: [Colors.black54, Colors.teal])
          ),
        ),
        actions: [
          IconButton(onPressed: (){},
              icon: Icon(Icons.person,
                size: 30,
                color: Colors.black,))
        ],
      ),
      drawer: Drawer(),
      bottomNavigationBar: BottomNavigationBar(
          onTap: (index) {
            setState(() {
              myIndex= index;
            });
          },
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home,),
              label: 'Home',
              backgroundColor: Colors.black87,),
            BottomNavigationBarItem(icon: Icon(Icons.search),
                label: 'Search',
                backgroundColor: Colors.black87
            ),
            BottomNavigationBarItem(icon: Icon(Icons.history),
                label: 'History',
                backgroundColor: Colors.black87
            ),
            BottomNavigationBarItem(icon: Icon(Icons.more),
                label: 'More',
                backgroundColor: Colors.black87),
          ]),
      body:
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                margin: EdgeInsets.all(18),
                padding: EdgeInsets.all(12),
                height: 130,
                width: 300,
                decoration: BoxDecoration(
                 color: tap? Colors.cyan: Colors.blueGrey ),
                child: Column(
                  children: [
                    Text('Hello User',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),),
                    Text('Balance Rs 80.27',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ), ),
                    Text('Recharge? Click here',
                    style: TextStyle(
                      letterSpacing: 1,
                      fontSize: 20,
                    ),),
                  ],
                ),
              ),

            ],
          ),
          Row(
            children: [
              AnimatedContainer(duration: Duration(milliseconds: 500),
                width: 300,
                height: 150,
                margin: EdgeInsets.all(12),
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    color: tap? Colors.blueAccent :Colors.red
                ),
                child: Center(child: Text(tap? 'Internet remaining': '2500 Mbs',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 25,
                  ),)),),
              Container(
                height: 150,
                width: 300,
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  color: tap? Colors.blueAccent: Colors.green,
                ),
                child: Center(
                  child: Text(tap? 'Minutes remaining': '1200 mins',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),),
                ),
              ),
              Container(
                height: 150,
                width: 300,
                padding: EdgeInsets.all(12),
                margin: EdgeInsets.all(12),
                child: Center(
                  child: Text(tap? 'SMS remaining' : '1500 SMS',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 25,
                    ),),
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  color: tap?Colors.blueAccent : Colors.limeAccent,
                ),
              ),
              Container(
                height: 150,
                width: 300,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  color: tap? Colors.blueAccent: Colors.deepPurple,
                ),
                child: Center(
                  child: Text(tap? 'Social Mbs': '2000 Mbs',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),),
                ),
              )
            ],
          ),
        ],
      ),
      backgroundColor: tap? Colors.blueGrey: Colors.black87,
      floatingActionButton: FloatingActionButton(
        onPressed: (){ setState(() {
          tap= !tap;
        });},
        child: Icon(Icons.touch_app,
          size: 25,),
        backgroundColor: Colors.teal,
      ),
    );
  }
}

