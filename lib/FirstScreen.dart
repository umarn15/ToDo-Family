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
    if (searchValue == 'babar azam') {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (context) => ScoreDataWidget()),
      );
    } else if (searchValue == 'virat kohli') {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (context) => player2()),
      );
    } else {
      setState(() {
        searchResult = 'Player not found';
      });
    }
  }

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
            padding: EdgeInsets.all(14.0),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                labelText: 'Search Player',
                suffixIcon: IconButton(
                  icon: Icon(Icons.search),
                  onPressed: searchPlayer,
                ),
              ),
            ),
          ),
          SizedBox(height: 8),
          Text(
            searchResult,
            style: TextStyle(
              color: Colors.red,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}

