import 'package:flutter/material.dart';
import 'package:untitled/BabarAzam.dart';
import 'package:untitled/Player2.dart';
import 'package:untitled/Player3.dart';
import 'package:url_launcher/url_launcher.dart';

class FirstScreen extends StatefulWidget {
  const FirstScreen({Key? key}) : super(key: key);

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  TextEditingController searchController = TextEditingController();
  String searchResult = '';

  void searchPlayer() {
    String searchValue = searchController.text.trim().toLowerCase();
    if (searchValue == 'babar azam' || searchValue == 'virat kohli' || searchValue == 'steven smith') {
     setState(() {
       searchResult = searchController.text;
     });
    } else {
      setState(() {
        searchResult = 'Player not found';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.blueGrey[800],
        title: Text('Cricinfo'),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.only(top: 24.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(14, 28, 12, 26),
                child: Text('Statsguru analysis',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold
                ),),
              ),
              Padding(
                padding: EdgeInsets.all(14.0),
                child: TextField(
                  cursorColor: Colors.white,
                  style: TextStyle(
                    color: Colors.white
                  ),
                  controller: searchController,
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.white)
                    ),
                    focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.white)
                    ),
                    labelText: 'Search Player',
                    labelStyle: TextStyle(
                      color: Colors.grey[200]
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(Icons.search,
                      color: Colors.white,),
                      onPressed: searchPlayer,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 6),
              Padding(
                padding: EdgeInsets.fromLTRB(8, 8, 8, 18),
                child: GestureDetector(
                  onTap: (){
                    String searchValue = searchController.text.trim().toLowerCase();
                    if (searchValue == 'babar azam') {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => ScoreDataWidget()),
                      );
                    } else if (searchValue == 'virat kohli') {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => player2()),
                      );
                    }
                    else if (searchValue == 'steven smith') {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => player3()),
                      );
                    }
                  },
                  child: searchController.text.isNotEmpty?
                  Container(
                    margin: EdgeInsets.all(12),
                    width: double.infinity,
                   decoration: BoxDecoration(
                     color: Colors.blueGrey[800],
                     borderRadius: BorderRadius.circular(12)
                   ),
                    child: Padding(
                      padding: EdgeInsets.all(14.0),
                      child: Text(
                        searchResult,
                        style: TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                            fontWeight: FontWeight.bold
                        ),
                      ),
                    ),
                  ) : SizedBox(),
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(16,36,14,14),
                child: Wrap(
                    children: [
                      Text('For an extensive list of predetermined cricket',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15
                      )),
                      Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(text: 'statistics, check out',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 15
                              ))
                            ]
                          )),
                      GestureDetector(
                        onTap: () async {
                          final url = 'https://stats.espncricinfo.com/ci/engine/records/index.html';
                          if (await canLaunchUrl(Uri.parse(url))) {
                            await launchUrl(Uri.parse(url));
                          }
                        },
                        child: Text(' Records section',
                            style: TextStyle(
                                color: Colors.blue,
                                fontSize: 16,
                              fontWeight: FontWeight.bold
                            )),
                      )
                  ])
                ),
            ],
          ),
        ),
      ),
    );
  }
}

