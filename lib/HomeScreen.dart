import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:html/parser.dart' as htmlParser;
import 'package:html/dom.dart' as htmlDom;
import 'package:untitled/SecondWebsite.dart';

class MyHomePage extends StatefulWidget {
  @override
  MyHomePageState createState() => MyHomePageState();
}

class MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[100],
      appBar: AppBar(
        title: Padding(
          padding: EdgeInsets.only(left: 18.0),
          child: GestureDetector(
              onTap: (){
                Navigator.of(context).push(MaterialPageRoute(builder: (context)=>SecondWeb()));
              },
              child: Text('Extracted data')),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: EdgeInsets.all(12.0),
                child: Text('Events List:',
                  style: TextStyle(
                    fontSize: 22,
                  ),),
              ),
              EventCard(
                eventUrl: "/2024/tutus-on-tour/hastings",
                eventName: "The Madeleines - Christmas at The Monkey House",
                imageUrl:
                "https://cdn.eventfinda.co.nz/uploads/events/transformed/1908290-820446-34.jpg",
                venue: "Monkey House Theatre, Whitianga, The Coromandel",
                date: "Today 7:30pm",
                category: 'Jazz',
              ),
              EventCard(
                eventUrl: "/2024/the-harmonic-resonators-encore-tour/tauranga",
                imageUrl:
                "https://cdn.eventfinda.co.nz/uploads/events/transformed/1905271-818874-34.jpg?v=2",
                eventName: "Jack Ansett: Closes His Eyes & Hopes It Goes Well",
                venue: "The Classic Comedy Club - Studio, CBD, Auckland",
                date: "Today 8:00pm",
                category: 'Comedy',
              ),
              EventCard(
                eventUrl: "/2024/greytown-heritage-house-and-garden-tour/wairarapa",
                imageUrl:
                "https://cdn.eventfinda.co.nz/uploads/events/transformed/1907437-820035-34.png",
                eventName: "Well Done Comedy",
                venue: "The Fringe Bar, Wellington",
                date: "Today 7:30pm",
                category: 'Comedy',
              ),
              EventCard(
                eventUrl: "/2024/greytown-heritage-house-and-garden-tour/wairarapa",
                imageUrl:
                "https://cdn.eventfinda.co.nz/uploads/events/transformed/1901355-817315-34.png",
                eventName: "Free Comedy - Open Mic",
                venue: "The Cook Cafe & Bar, Hamilton, Waikato",
                date: "Today 9:00pm",
                category: 'Comedy',
              ),
              EventCard(
                eventUrl: "/2024/greytown-heritage-house-and-garden-tour/wairarapa",
                imageUrl:
                "https://cdn.eventfinda.co.nz/uploads/events/transformed/1912299-821570-34.jpg?v=2",
                eventName: "Midweek Maestros - OddJive; Mintaka; Grains",
                venue: "Valhalla, Wellington",
                date: "Today 7:30pm",
                category: 'Funk',
              ),
              EventCard(
                eventUrl: "/2023/friday-laughs-at-fringe-bar/wellington",
                imageUrl:
                "https://cdn.eventfinda.co.nz/uploads/events/transformed/1918851-772278-34.jpg",
                eventName: "Friday Laughs at Fringe Bar",
                venue: "The Fringe Bar, Wellington",
                date: "Fri 8 Dec 8:00pm",
                category: 'Comedy',
              ),
              // Add more EventCard widgets for other events
            ],
          ),
        ),
      ),
    );
  }
}

class EventCard extends StatelessWidget {
  final String eventName;
  final String imageUrl;
  final String venue;
  final String date;
  final String category;
  final String eventUrl;

  EventCard({
    required this.eventName,
    required this.imageUrl,
    required this.venue,
    required this.date,
    required this.eventUrl,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: (){
            print('Attempting to launch URL: $eventUrl');


          },
          child: Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.network(
                  imageUrl,
                  height: 200.0,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        eventName,
                        style: TextStyle(
                          fontSize: 20.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8.0),
                      Text(venue),
                      SizedBox(height: 8.0),
                      Text(date),
                      SizedBox(height: 8.0),
                      Text(category),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
