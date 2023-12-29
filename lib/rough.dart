import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:html/parser.dart' as parser;
import 'package:html/dom.dart' as dom;

class rough extends StatefulWidget {
  const rough({super.key});

  @override
  State<rough> createState() => _roughState();
}

class _roughState extends State<rough> {
  String inningsData = '';

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future<void> fetchData() async {
    final response = await http.get(Uri.parse('https://stats.espncricinfo.com/ci/engine/player/253802.html?class=2;template=results;type=allround;view=innings'));

    if (response.statusCode == 200) {
      final document = parser.parse(response.body);
      final elements = document.querySelectorAll('.engineTable > tbody > tr:not(.head)');

      String data = '';

      for (var element in elements) {
        data += element.text + '\n';
      }

      setState(() {
        inningsData = data;
      });
    } else {
      throw Exception('Failed to fetch data');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Player Innings Stats'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Text(
            inningsData.isNotEmpty ? inningsData : 'Loading...',
            style: TextStyle(fontSize: 16.0),
          ),
        ),
      ),
    );
  }
}
