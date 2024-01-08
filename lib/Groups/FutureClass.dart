import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:untitled/Groups/StreamClass.dart';

class DBFuture {
  FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final DatabaseReference usersRef= FirebaseDatabase.instance.ref('users');

  Future<String> createTodoGroup(
      String groupName, User user, String initialTask) async {
    String retVal = "error";
    List<String> members = [user.userId]; // Initialized with user's uid
    try {
      DocumentReference _docRef = await _firestore.collection("todo_groups").add({
        'group_name': groupName.trim(),
        'admin_id': user.userId,
        'members': members,
        'group_created': Timestamp.now(),
        'tasks': [initialTask], // Initial task added here
      });

      await _firestore.collection("users").doc(user.userId).update({
        'groupId': _docRef.id,
      });

      retVal = "success";
    } catch (e) {
      print(e);
    }

    return retVal;
  }

  Future<String> joinTodoGroup(String groupId, User userModel) async {
    String retVal = "error";
    try {
      await _firestore.collection("todo_groups").doc(groupId).update({
        'members': FieldValue.arrayUnion([userModel.userId]),
      });

      await _firestore.collection("users").doc(userModel.userId).update({
        'groupId': groupId.trim(),
      });

      retVal = "success";
    } catch (e) {
      print(e);
    }

    return retVal;
  }

  Future<String> leaveTodoGroup(String groupId, User userModel) async {
    String retVal = "error";
    try {
      await _firestore.collection("todo_groups").doc(groupId).update({
        'members': FieldValue.arrayRemove([userModel.userId]),
      });

      await _firestore.collection("users").doc(userModel.userId).update({
        'groupId': null,
      });

      retVal = "success";
    } catch (e) {
      print(e);
    }

    return retVal;
  }
}

