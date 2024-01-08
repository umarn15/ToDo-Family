import 'package:cloud_firestore/cloud_firestore.dart';

class GroupService {
  final CollectionReference _groupsCollection =
  FirebaseFirestore.instance.collection('groups');

  Future<String> createGroup(String groupName, String leaderId) async {
    String retVal = "error";
    try {
      DocumentReference docRef = await _groupsCollection.add({
        'groupName': groupName,
        'leaderId': leaderId,
        'members': [leaderId],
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
