import 'package:flutter/material.dart';

class Soban2 extends StatefulWidget {
  const Soban2({super.key});

  @override
  State<Soban2> createState() => _Soban2State();
}

class _Soban2State extends State<Soban2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text("My order"),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: Colors.white,
          ),
          splashRadius: 20,
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.restaurant_menu,
              color: Colors.white,
            ),
            splashRadius: 20,
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Center(
              child: Container(
                width: 320,
                height: 330,
                margin: EdgeInsets.only(top: 34),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  color: Colors.grey[200],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 22, top: 22),
                      child: Text(
                        "Carbonara",
                        style:
                        TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: 42),
                          child: Text(
                            "1/4",
                            style: TextStyle(
                                fontSize: 10, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 23),
                      child: Text(
                        "240g  -  RS1000",
                        style: TextStyle(fontSize: 11),
                      ),
                    ),
                    Center(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 70),
                          child: Image.asset("assets/images/food8.png"),
                        )),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 34, top: 34),
              child: Row(
                children: [
                  Text(
                    "Details",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 210),
                    child: Text(
                      "See more",
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              color: Colors.black,
              child: Row(
                children: [
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 12, top: 12),
                        child: Row(
                          children: [
                            Container(
                              margin: EdgeInsets.only(right: 5),
                              width: 100,
                              height: 120,
                              decoration: BoxDecoration(
                                  color: Colors.indigo,
                                  borderRadius: BorderRadius.circular(24)),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "Average Rate",
                                    style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white),
                                  ),
                                  Text(
                                    "4.65",
                                    style: TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white),
                                  ),
                                  Image.asset(
                                    "assets/images/graph.png",
                                    scale: 3,
                                  )
                                ],
                              ),
                            ),
                            Container(
                              margin: EdgeInsets.only(left: 0),
                              width: 100,
                              height: 120,
                              decoration: BoxDecoration(
                                  color: Colors.grey[200],
                                  borderRadius: BorderRadius.circular(24)),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    "assets/images/clock.png",
                                    scale: 6,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(top: 22),
                                    child: Text(
                                      "Delivery Time",
                                      style: TextStyle(fontSize: 10),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text(
                                      "12:45",
                                      style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 12, top: 10),
                        child: Container(
                          padding: EdgeInsets.only(top: 12,left: 16),
                          width: 200,
                          height: 90,
                          decoration: BoxDecoration(
                              color: Colors.white12,
                              borderRadius: BorderRadius.circular(12)),
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Delivery address",style: TextStyle(color: Colors.white38),),
                              Padding(
                                padding: const EdgeInsets.only(top: 8.0,left: 8),
                                child: Text("6391 Elgin St.Celina,",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 4.0,left: 8),
                                child: Text("Delaware 10299",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
                              ),
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 12, left: 8),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        width: 140,
                        height: 220,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 18),
                              child: Image.asset(
                                "assets/images/card.png",
                                scale: 3,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: Text(
                                "RS 1000",
                                style: TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.bold),
                              ),
                            ),
                            Text("Total"),
                            Padding(
                              padding: const EdgeInsets.only(top: 49),
                              child: Container(
                                width: double.infinity,
                                height: 50,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.vertical(
                                      top: Radius.circular(22)),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Container(
                                      padding: EdgeInsets.all(4),
                                      margin: EdgeInsets.only(left: 12,right: 18),
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.black,
                                      ),
                                      child: Icon(Icons.chevron_right,color: Colors.white,size: 28,),
                                    ),
                                    Text('Pay now',style: TextStyle(fontWeight: FontWeight.bold),)
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

