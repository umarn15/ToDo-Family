import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:untitled/Auth/AuthService.dart';
import 'package:untitled/Auth/Login.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:untitled/ToDo/GroupMembers.dart';
import 'package:untitled/ToDo/homescreen.dart';

void main () async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
        create: (_) => SelectedMember(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home:AuthService().handleAuth(),
        theme: ThemeData(textTheme: TextTheme(bodyMedium: GoogleFonts.inter())),
      ),
    );
  }
}

