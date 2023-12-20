import 'package:flutter/material.dart';
import 'package:untitled/BabarAzam.dart';
import 'package:untitled/Player2.dart';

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
    if (searchValue == 'babar azam' || searchValue == 'virat kohli') {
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
        title: Text('Player Data'),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.only(top: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
            SizedBox(height: 8),
            Padding(
              padding: EdgeInsets.all(8.0),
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
                    padding: EdgeInsets.all(12.0),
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
          ],
        ),
      ),
    );
  }
}

