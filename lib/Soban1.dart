import'package:flutter/material.dart';

class Soban1 extends StatefulWidget {
  const Soban1({super.key});

  @override
  State<Soban1> createState() => _Soban1State();
}

class _Soban1State extends State<Soban1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                        splashRadius: 20,
                        onPressed: () {},
                        icon: Icon(
                          CupertinoIcons.line_horizontal_3,
                          size: 30,
                        )),
                    IconButton(
                        splashRadius: 20,
                        onPressed: () {},
                        icon: Icon(
                          CupertinoIcons.person_crop_rectangle_fill,
                          size: 30,
                        ))
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 12, top: 34),
                  child: Text(
                    "What would",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 12),
                      child: Text(
                        "you",
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                    ),
                    Text(
                      " like to order?",
                      style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.black38),
                    )
                  ],
                ),
                Center(
                  child: Container(
                      padding: EdgeInsets.only(top: 24),
                      margin: EdgeInsets.symmetric(horizontal: 12),
                      width: double.infinity,
                      child: TextField(
                        cursorColor: Colors.black,
                        decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.grey[200],
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: Colors.black, width: 2),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: Colors.white, width: 2),
                            ),
                            focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: Colors.black38,
                                  width: 2,
                                )),
                            hintText: "Search food",
                            hintStyle: TextStyle(fontSize: 14),
                            suffixIcon: Icon(
                              CupertinoIcons.search,
                              color: Colors.black,
                            )),
                      )),
                ),
                Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: Container(
                    color: Colors.white,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              Container(
                                width: 150,
                                height: 200,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    color: Colors.indigo[600]),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Padding(
                                      padding:
                                      const EdgeInsets.only(top: 55, left: 15),
                                      child: Image.asset(
                                        "assets/images/food5.png",
                                        scale: 1,
                                      ),
                                    ),
                                    Container(
                                      margin: EdgeInsets.only(top: 10),
                                      width: 135,
                                      height: 40,
                                      decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(22)),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            "Meal",
                                            style: TextStyle(color: Colors.black54),
                                          ),
                                          Padding(
                                            padding:
                                            const EdgeInsets.only(left: 21),
                                            child: Text(
                                              "RS 1000",
                                              style: TextStyle(
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                margin: EdgeInsets.only(top: 12),
                                width: 150,
                                height: 160,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    color: Colors.grey[300]),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 16.0),
                                      child: Image.asset(
                                        "assets/images/food6.png",
                                        scale: 3,
                                      ),
                                    ),
                                    Container(
                                      margin: EdgeInsets.only(top: 8),
                                      width: 135,
                                      height: 40,
                                      decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(22)),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            "Zinger",
                                            style: TextStyle(color: Colors.black54),
                                          ),
                                          Padding(
                                            padding:
                                            const EdgeInsets.only(left: 26),
                                            child: Text(
                                              "RS 400",
                                              style: TextStyle(
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              Container(
                                width: 150,
                                height: 160,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: Colors.pink[50],
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 16.0),
                                      child: Image.asset(
                                        "assets/images/food3.png",
                                        scale: 3,
                                      ),
                                    ),
                                    Container(
                                      margin: EdgeInsets.only(top: 8),
                                      width: 135,
                                      height: 40,
                                      decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(22)),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            "Burger",
                                            style: TextStyle(color: Colors.black54),
                                          ),
                                          Padding(
                                            padding:
                                            const EdgeInsets.only(left: 21),
                                            child: Text(
                                              "RS 500",
                                              style: TextStyle(
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                margin: EdgeInsets.only(top: 12),
                                width: 150,
                                height: 200,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    color: Colors.pink[100]),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 16.0),
                                      child: Image.asset(
                                        "assets/images/food0.png",
                                        scale: 3,
                                      ),
                                    ),
                                    Container(
                                      margin: EdgeInsets.only(top: 22),
                                      width: 135,
                                      height: 40,
                                      decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(22)),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            "HotDog",
                                            style: TextStyle(color: Colors.black54),
                                          ),
                                          Padding(
                                            padding:
                                            const EdgeInsets.only(left: 21),
                                            child: Text(
                                              "RS 800",
                                              style: TextStyle(
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Container(
        margin: EdgeInsets.all(12),
        padding: EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(34)
        ),
        child: GNav(
            mainAxisAlignment: MainAxisAlignment.center,
            backgroundColor: Colors.transparent,
            tabs: [
              GButton(onPressed: (){
              },
                icon: CupertinoIcons.home,
                iconColor: Colors.grey,
                iconActiveColor: Colors.white,
              ),
              GButton(
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>Work2()));
                },
                icon: CupertinoIcons.bag,
                iconColor: Colors.grey,
                iconActiveColor: Colors.white,
              ),
              GButton(
                icon: CupertinoIcons.bell,
                iconColor: Colors.grey,
                iconActiveColor: Colors.white,
              ),
              GButton(
                icon: CupertinoIcons.gear,
                iconColor: Colors.grey,
                iconActiveColor: Colors.white,
              ),
            ]),
      ),
    );
  }
}

