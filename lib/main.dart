import 'package:flutter/material.dart';
import 'package:untitled/2nd%20Folder/Builder.dart';
import 'package:untitled/2nd%20Folder/Contacts.dart';
import 'package:untitled/2nd%20Folder/FirstScreen.dart';
import 'package:untitled/2nd%20Folder/SecondScreen.dart';
import 'package:untitled/2nd%20Folder/ThirdScreen.dart';
import 'package:untitled/3rd%20Folder/Loading.dart';
import 'package:untitled/3rd%20Folder/Tabs.dart';
import 'package:untitled/3rd%20Folder/alert_dialog.dart';
import 'package:untitled/3rd%20Folder/pageview.dart';
import 'package:untitled/3rd%20Folder/textfield.dart';
import 'package:untitled/4th%20Folder/BottomNavBar.dart';
import 'package:untitled/4th%20Folder/Rough.dart';
import 'package:untitled/Gestures.dart';
import 'package:untitled/Lists.dart';
import 'package:untitled/Practice.dart';
import 'package:untitled/PracticePage.dart';
import '3rd Folder/ChipSwitch.dart';
import '4th Folder/UI.dart';
import '4th Folder/container.dart';
import 'Sliver.dart';
import 'package:google_fonts/google_fonts.dart';

void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:NavBar(),
      theme: ThemeData(textTheme: TextTheme(bodyText2: GoogleFonts.inter())),
    );
  }
}

