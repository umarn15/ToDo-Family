import 'package:firebase_database/firebase_database.dart';

class FirebaseService {
  final DatabaseReference usersRef = FirebaseDatabase.instance.reference().child('users');

  Future<String?> getFCMTokenForUser(String userId) async {
    try {
      DataSnapshot snapshot = await usersRef.child(userId).child('token').get();
      return snapshot.value?.toString();
    } catch (error) {
      print('Error fetching FCM token: $error');
      return null;
    }
  }
}
