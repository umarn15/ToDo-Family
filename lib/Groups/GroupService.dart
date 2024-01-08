import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class GroupService {
  final CollectionReference _groupsCollection =
  FirebaseFirestore.instance.collection('groups');

  Future<String> createGroup(String groupName, String leaderId) async {
    String retVal = "error";
    try {
      DocumentReference docRef = await _groupsCollection.add({
        'groupName': 'Family Group',
        'leaderId': FirebaseAuth.instance.currentUser!.uid,
        'members': {leaderId: true},
      });
      retVal = docRef.id;
    } catch (e) {
      print(e.toString());
    }
    return retVal;
  }

  Future<String> joinGroup(String groupId, String memberId) async {
    String retVal = "error";
    try {
      memberId = FirebaseAuth.instance.currentUser!.uid;
      await _groupsCollection.doc(groupId).update({
        'members': FieldValue.arrayUnion([memberId]),
      });
      retVal = "success";
    } catch (e) {
      print(e.toString());
    }
    return retVal;
  }
}
