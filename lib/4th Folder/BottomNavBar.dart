import 'package:flutter/material.dart';
import 'package:untitled/2nd%20Folder/Builder.dart';
import 'package:untitled/2nd%20Folder/Contacts.dart';
import 'package:untitled/4th%20Folder/UI.dart';
import 'package:untitled/Gestures.dart';

class NavBar extends StatefulWidget {
  const NavBar({super.key});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  List<NavigationItems> myList = [
    NavigationItems(icon: Icons.home, label: "Home"),
    NavigationItems(icon: Icons.person, label: "Profile"),
    NavigationItems(icon: Icons.settings, label: "Contacts"),
  ];
  final controller = PageController();
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: AlignmentDirectional.bottomCenter,
        children: [
          PageView(
            onPageChanged: (index){
              setState(() {
                currentIndex = index;
              });
            },
            controller: controller,
            scrollDirection: Axis.horizontal,
            children: [Gestures(),UI(),Builder1(),],
          ),
          Container(
            height: 50,
            margin: EdgeInsets.symmetric(vertical: 0, horizontal: 15),
            width: double.infinity,
            decoration: BoxDecoration(
                color: Colors.indigo,
                borderRadius: BorderRadius.circular(18)),
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(myList.length, (index) {
                  final data = myList[index];
                  final selected = currentIndex == index;
                  return GestureDetector(
                  onTap: () {
                  setState(() {
                  currentIndex = index;
                  });
                  controller.animateToPage(currentIndex,
                  duration: Duration(milliseconds: 500),
                  curve: Curves.linear);
                  },
                  child: Container(
                  padding: EdgeInsets.all(8),
                  margin: EdgeInsets.all(6),
                  decoration: BoxDecoration(
                  color: selected ? Colors.grey[300] : Colors.transparent,
                  borderRadius: BorderRadius.circular(20)),
                  child: Row(
                  children: [
                  Icon(
                  data.icon,
                  color: selected ? Colors.black : Colors.white,
                  ),
                  if (selected) Text(data.label),
                  ],
                  ),
                  ),
                  );
                })),
          )
        ],
      ),
    );
  }
}
class NavigationItems {
  final IconData icon;
  final String label;
  NavigationItems({required this.icon, required this.label});
// NavigationItems({required this.});
}
