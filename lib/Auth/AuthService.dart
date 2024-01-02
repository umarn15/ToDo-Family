import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:untitled/ToDo/homescreen.dart';
import 'Login.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Check authentication state
  handleAuth() {
    return StreamBuilder<User?>(
      stream: _auth.authStateChanges(),
      builder: (BuildContext context, snapshot) {
        if (snapshot.connectionState == ConnectionState.active) {
          if (snapshot.hasData) {
            return HomeScreen();
          } else {
            return LoginScreen();
          }
        }
        return Scaffold(
          body: Center(
            child: CircularProgressIndicator(),
          ),
        );
      },
    );
  }

  // Sign out
  signOut() {
    _auth.signOut();
  }

  // Get current user
  getCurrentUser() {
    return _auth.currentUser;
  }
}
