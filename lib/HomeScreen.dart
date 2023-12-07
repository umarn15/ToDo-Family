import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:html/parser.dart' as htmlParser;
import 'package:html/dom.dart' as htmlDom;
import 'package:untitled/SecondWebsite.dart';
import 'package:url_launcher/url_launcher.dart';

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
          padding: EdgeInsets.only(left: 8.0),
          child: GestureDetector(
              onTap: (){
                Navigator.of(context).push(MaterialPageRoute(builder: (context)=>SecondWeb()));
              },
              child: Text('Event Finder Nz')),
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
                eventUrl: "https://www.eventfinda.co.nz/2023/the-madeleines/the-coromandel",
                eventName: "The Madeleines - Christmas Cabaret",
                imageUrl:
                "https://cdn.eventfinda.co.nz/uploads/events/transformed/1916799-823624-34.jpg?v=5",
                venue: "Hahei Community Hall, Hahei, The Coromandel",
                date: "Sat 16 Dec 7:00pm",
              ),
              EventCard(
                eventUrl: "https://www.eventfinda.co.nz/2023/paint-chill-sat-arvo-busy-bees/auckland",
                imageUrl:
                "https://cdn.eventfinda.co.nz/uploads/events/transformed/1917246-823855-34.jpg?v=2",
                eventName: "Paint & Chill Sat Arvo - Busy Bees!",
                venue: "Auckland City Hotel, CBD, Auckland",
                date: "Sat 16 Dec 3:00pm",
              ),
              EventCard(
                eventUrl: "https://www.eventfinda.co.nz/2023/christmas-day-lunch-buffet-2023/auckland/waimauku",
                imageUrl:
                "https://cdn.eventfinda.co.nz/uploads/events/transformed/1894810-814483-34.jpg?v=3",
                eventName: "Christmas Day Lunch Buffet 2023",
                venue: "Settlers Country Manor, Waimauku, Auckland",
                date: "Mon 25 Dec 11:00am",
              ),
              EventCard(
                eventUrl: "https://www.eventfinda.co.nz/2023/papakuras-got-talent/auckland/papakura",
                imageUrl:
                "https://cdn.eventfinda.co.nz/uploads/events/transformed/1914789-822690-34.jpg?v=2",
                eventName: "Papakura's Got Talent",
                venue: "Stampede Bar & Grill, Papakura, Auckland",
                date: "Thu 14 Dec 8:00pm ",
              ),
              EventCard(
                eventUrl: "https://www.eventfinda.co.nz/2024/the-harmonic-resonators-encore-tour/whangarei",
                imageUrl:
                "https://cdn.eventfinda.co.nz/uploads/events/transformed/1909842-821143-34.png",
                eventName: "The Harmonic Resonators Encore Tour",
                venue: "Forum North, Whangarei",
                date: "Sat 3 Feb 7:00pm",
              ),
              EventCard(
                eventUrl: "https://www.eventfinda.co.nz/2023/friday-laughs-at-fringe-bar/wellington",
                imageUrl:
                "https://cdn.eventfinda.co.nz/uploads/events/transformed/1918851-772278-34.jpg",
                eventName: "Friday Laughs at Fringe Bar",
                venue: "The Fringe Bar, Wellington",
                date: "Fri 8 Dec 8:00pm",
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
  final String eventUrl;

  EventCard({
    required this.eventName,
    required this.imageUrl,
    required this.venue,
    required this.date,
    required this.eventUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
        onTap: () async {
      final url = Uri.parse(eventUrl);
      if(await canLaunchUrl(url)){
        await launchUrl(url);
        print('clicked');
      }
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
  void launchEventUrl() async {
    print('Attempting to launch URL: $eventUrl');
    if (await canLaunchUrl(Uri.parse(eventUrl))) {
      await launchUrl(Uri.parse(eventUrl));
    } else {
      print('Could not launch URL: $eventUrl');
    }
  }
}
