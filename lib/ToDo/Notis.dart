import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:convert';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:firebase_core/firebase_core.dart';
import 'package:untitled/Auth/FirebaseService.dart';

int messageCount = 0;

String constructFCMPayload(String? token) {
  messageCount++;
  return jsonEncode({
    'token': token,
    'data': {
      'via': 'FlutterFire Cloud Messaging!!!',
      'count': messageCount.toString(),
    },
    'notification': {
      'title': 'You were assigned a task',
      'body': 'This notification (#$messageCount) was created via FCM!',
    },
  });
}

class Notifications extends StatefulWidget {
  const Notifications({super.key});

  @override
  State<Notifications> createState() => _NotificationsState();
}

class _NotificationsState extends State<Notifications> {

  final FirebaseService firebaseService = FirebaseService();
  final String userId = FirebaseAuth.instance.currentUser!.uid;
  String? fcmToken = '';

  Future<void> sendPushMessage() async {
    if (fcmToken == null) {
      print('Unable to send FCM message, no token exists.');
      return;
    }

    try {
      await http.post(
        Uri.parse('https://api.rnfirebase.io/messaging/send'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: constructFCMPayload(fcmToken),
      );
      print('FCM request for device sent!');
    } catch (e) {
      print(e);
    }
  }
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String?>(
      future: firebaseService.getFCMTokenForUser(userId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return CircularProgressIndicator(); // Loading indicator while fetching data
        } else if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        } else if (snapshot.hasData) {
          fcmToken = snapshot.data;
          return Text('FCM Token: $fcmToken');
        } else {
          return Text('No data available');
        }
      },
    );
  }
}
