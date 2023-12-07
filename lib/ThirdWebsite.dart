import 'package:flutter/material.dart';
import 'package:html/parser.dart' as htmlParser;
import 'package:html/dom.dart' as htmlDom;
import 'package:url_launcher/url_launcher.dart';

class ThirdWeb extends StatefulWidget {
  const ThirdWeb({super.key});

  @override
  State<ThirdWeb> createState() => _ThirdWebState();
}

class _ThirdWebState extends State<ThirdWeb> {
  final String htmlContent = '''
      <!-- Paste your HTML content here -->
      <li eid="200025895409930" data-link="https://allevents.in/karachi/love-drugs-and-rock-n-roll/200025895409930?ref=eventlist-cat" data-external="true" class="item event-item box-link f" style="overflow: hidden;"><!----> <div class="ellipsis-btn-join-event"><div class="dropdown pull-right"><div class="interest-animate"></div> <div class="interest-animate"></div> <div class="interest-animate"></div> <div class="interest-animate"></div> <div class="interest-animate"></div> <div class="interest-animate"></div> <div class="interest-animate"></div> <i title="I am interested" data-eid="200025895409930" class="icon-star-empty"></i></div></div> <div class="ellipsis-btn"><div class="dropdown pull-right org-cat"><button type="button" title="Event Actions" aria-label="Follow Actions" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false" data-track="EventListNew|click|OrgCatDropdown" class="btn dropdown-toggle track evActionsDD"><i class="icon-ellipsis-vertical"></i></button> <ul aria-label="Actions" class="dropdown-menu event-dropdown-menu dot-drop-menu"><li class="event-dropdown"><div class="dropdown-item toh tltp"><a><span class="org-name toh">UIT Character Building Society</span></a> <button title="Follow this organizer" data-value="12750509" data-type="organizer-id" class="pull-right"><i class="icon icon-plus mr5 pull-left"></i><span class="follow-span" style="margin: auto;">Follow</span></button></div></li> </ul></div></div> <div class="thumb"><!----> <img alt="Banner" class="card-img-top" data-src="https://cdn-az.allevents.in/events5/banners/60bce0e1c5764ff6aad8cf7a8e1635370f3d5463fe61fe59366c8ed4331bcd70-rimg-w648-h864-gmir.jpg?v=1701912809" src="https://cdn-az.allevents.in/events5/banners/60bce0e1c5764ff6aad8cf7a8e1635370f3d5463fe61fe59366c8ed4331bcd70-rimg-w648-h864-gmir.jpg?v=1701912809" lazy="loaded"></div> <div class="meta"><div><div class="meta-left"><span class="up-month">Dec</span> <span class="up-day">07</span> <!----> <!----></div> <div class="meta-right"><!----> <div property="summary" class="title" style="overflow-wrap: break-word;"><div class="pull-left w100"><a href="https://allevents.in/karachi/love-drugs-and-rock-n-roll/200025895409930?ref=eventlist-cat" title="Love, Drugs &amp; Rock n Roll" target="_blank"><h3>Love, Drugs &amp; Rock n Roll</h3></a></div> <!----></div> <span class="venue toh">
                            UIT University
                        </span> <!----> <!----></div></div> <!----></div></li>

      <li eid="200025895405822" data-link="https://allevents.in/karachi/damas-karachi-jewellery-exhibition-2023/200025895405822?ref=eventlist-cat" data-external="true" class="item event-item box-link f" style="overflow: hidden;"><!----> <div class="ellipsis-btn-join-event"><div class="dropdown pull-right"><div class="interest-animate"></div> <div class="interest-animate"></div> <div class="interest-animate"></div> <div class="interest-animate"></div> <div class="interest-animate"></div> <div class="interest-animate"></div> <div class="interest-animate"></div> <i title="I am interested" data-eid="200025895405822" class="icon-star-empty"></i></div></div> <div class="ellipsis-btn"><div class="dropdown pull-right org-cat"><button type="button" title="Event Actions" aria-label="Follow Actions" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false" data-track="EventListNew|click|OrgCatDropdown" class="btn dropdown-toggle track evActionsDD"><i class="icon-ellipsis-vertical"></i></button> <ul aria-label="Actions" class="dropdown-menu event-dropdown-menu dot-drop-menu"><li class="event-dropdown"><div class="dropdown-item toh tltp"><a><span class="org-name toh">Damas Pakistan</span></a> <button title="Follow this organizer" data-value="7732075" data-type="organizer-id" class="pull-right"><i class="icon icon-plus mr5 pull-left"></i><span class="follow-span" style="margin: auto;">Follow</span></button></div></li> <li class="event-dropdown"><div class="dropdown-item toh tltp"><span class="toh interest-name">jewellery</span> <button title="Follow this category" data-type="Interest" data-value="jewellery" class="pull-right"><i class="icon icon-plus mr5 pull-left"></i><span class="follow-span" style="margin: auto;">Follow</span></button></div></li></ul></div></div> <div class="thumb"><!----> <img alt="Banner" class="card-img-top" data-src="https://cdn-az.allevents.in/events10/banners/a0e5e0489447e90341bf214d1bd0388b1fecc0027348aaa5647ceedb9c0d87af-rimg-w960-h502-gmir.jpg?v=1701912798" src="https://cdn-az.allevents.in/events10/banners/a0e5e0489447e90341bf214d1bd0388b1fecc0027348aaa5647ceedb9c0d87af-rimg-w960-h502-gmir.jpg?v=1701912798" lazy="loaded"></div> <div class="meta"><div><div class="meta-left"><span class="up-month">Dec</span> <span class="up-day">07</span> <!----> <!----></div> <div class="meta-right"><!----> <div property="summary" class="title" style="overflow-wrap: break-word;"><div class="pull-left w100"><a href="https://allevents.in/karachi/damas-karachi-jewellery-exhibition-2023/200025895405822?ref=eventlist-cat" title="Damas Karachi Jewellery Exhibition 2023" target="_blank"><h3>Damas Karachi Jewellery Exhibition 2023</h3></a></div> <!----></div> <span class="venue toh">
                            PC Hotel Karachi
                        </span> <!----> <!----></div></div> <!----></div></li>
                        
                        <li eid="200025895406523" data-link="https://allevents.in/karachi/habits-of-a-confident-muslim/200025895406523?ref=eventlist-cat" data-external="true" class="item event-item box-link f" style="overflow: hidden;"><!----> <div class="ellipsis-btn-join-event"><div class="dropdown pull-right"><div class="interest-animate"></div> <div class="interest-animate"></div> <div class="interest-animate"></div> <div class="interest-animate"></div> <div class="interest-animate"></div> <div class="interest-animate"></div> <div class="interest-animate"></div> <i title="I am interested" data-eid="200025895406523" class="icon-star-empty"></i></div></div> <div class="ellipsis-btn"><div class="dropdown pull-right org-cat"><button type="button" title="Event Actions" aria-label="Follow Actions" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false" data-track="EventListNew|click|OrgCatDropdown" class="btn dropdown-toggle track evActionsDD"><i class="icon-ellipsis-vertical"></i></button> <ul aria-label="Actions" class="dropdown-menu event-dropdown-menu dot-drop-menu"><li class="event-dropdown"><div class="dropdown-item toh tltp"><a><span class="org-name toh">Azaan Institute</span></a> <button title="Follow this organizer" data-value="23191349" data-type="organizer-id" class="pull-right"><i class="icon icon-plus mr5 pull-left"></i><span class="follow-span" style="margin: auto;">Follow</span></button></div></li> </ul></div></div> <div class="thumb"><!----> <img alt="Banner" class="card-img-top" data-src="https://cdn-az.allevents.in/events2/banners/5b995e5f8804bebb4f518a208a8c2b8ddb080d2805cbb98909b836285c9d8f86-rimg-w960-h960-gmir.jpg?v=1701912801" src="https://cdn-az.allevents.in/events2/banners/5b995e5f8804bebb4f518a208a8c2b8ddb080d2805cbb98909b836285c9d8f86-rimg-w960-h960-gmir.jpg?v=1701912801" lazy="loaded"></div> <div class="meta"><div><div class="meta-left"><span class="up-month">Dec</span> <span class="up-day">07</span> <!----> <!----></div> <div class="meta-right"><!----> <div property="summary" class="title" style="overflow-wrap: break-word;"><div class="pull-left w100"><a href="https://allevents.in/karachi/habits-of-a-confident-muslim/200025895406523?ref=eventlist-cat" title="Habits of a Confident Muslim" target="_blank"><h3>Habits of a Confident Muslim</h3></a></div> <!----></div> <span class="venue toh">
				        	The Campus
				        </span> <!----> <!----></div></div> <!----></div></li>
				        
			<li eid="200025895407225" data-link="https://allevents.in/karachi/orientation-class/200025895407225?ref=eventlist-cat" data-external="true" class="item event-item box-link f"><!----> <div class="ellipsis-btn-join-event"><div class="dropdown pull-right"><div class="interest-animate"></div> <div class="interest-animate"></div> <div class="interest-animate"></div> <div class="interest-animate"></div> <div class="interest-animate"></div> <div class="interest-animate"></div> <div class="interest-animate"></div> <i title="I am interested" data-eid="200025895407225" class="icon-star-empty"></i></div></div> <div class="ellipsis-btn"><div class="dropdown pull-right org-cat"><button type="button" title="Event Actions" aria-label="Follow Actions" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false" data-track="EventListNew|click|OrgCatDropdown" class="btn dropdown-toggle track evActionsDD"><i class="icon-ellipsis-vertical"></i></button> <ul aria-label="Actions" class="dropdown-menu event-dropdown-menu dot-drop-menu"><li class="event-dropdown"><div class="dropdown-item toh tltp"><a><span class="org-name toh">Aarfi Students Centre</span></a> <button title="Follow this organizer" data-value="23333266" data-type="organizer-id" class="pull-right"><i class="icon icon-plus mr5 pull-left"></i><span class="follow-span" style="margin: auto;">Follow</span></button></div></li> </ul></div></div> <div class="thumb"><!----> <img alt="Banner" class="card-img-top" data-src="https://cdn-az.allevents.in/events6/banners/61b055a4e7be8dcc3ee86fd86e4b7acb8549f23cdbf8c5c9ce3b2cec6a2d1502-rimg-w960-h548-gmir.jpg?v=1701912802" src="https://cdn-az.allevents.in/events6/banners/61b055a4e7be8dcc3ee86fd86e4b7acb8549f23cdbf8c5c9ce3b2cec6a2d1502-rimg-w960-h548-gmir.jpg?v=1701912802" lazy="loaded"></div> <div class="meta"><div><div class="meta-left"><span class="up-month">Dec</span> <span class="up-day">07</span> <!----> <!----></div> <div class="meta-right"><!----> <div property="summary" class="title" style="overflow-wrap: break-word;"><div class="pull-left w100"><a href="https://allevents.in/karachi/orientation-class/200025895407225?ref=eventlist-cat" title="Orientation Class" target="_blank"><h3>Orientation Class</h3></a></div> <!----></div> <span class="venue toh">
				        	Aarfi O A Levels coaching classes
				        </span> <!----> <!----></div></div> <!----></div></li> 	        
  ''';

  List<Map<String, String>> extractEventData() {
    List<Map<String, String>> events = [];

    htmlDom.Document document = htmlParser.parse(htmlContent);
    var eventItems = document.querySelectorAll('.item.event-item');

    for (var eventItem in eventItems) {
      String title = eventItem.querySelector('h3')?.text ?? 'No Title';
      String date = eventItem.querySelector('.up-month')?.text ?? '';
      String venue = eventItem.querySelector('.venue')?.text ?? '';
      String imageUrl =
          eventItem.querySelector('.card-img-top')?.attributes['data-src'] ??
              '';

      events.add({
        'title': title,
        'date': date,
        'venue': venue,
        'imageUrl': imageUrl,
      });
    }

    return events;
  }

  @override
  Widget build(BuildContext context) {
    List<Map<String, String>> events = extractEventData();

    return Scaffold(
      appBar: AppBar(
        title: Text('Karachi Events'),
      ),
      body: ListView.builder(
      itemCount: events.length,
      itemBuilder: (context, index) {
        return Card(
          margin: EdgeInsets.all(8.0),
          child: Column(
            children: [
              Image.network(
                events[index]['imageUrl']!,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      events[index]['title']!,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      '${events[index]['date']} | ${events[index]['venue']}',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
      ));
  }
}
