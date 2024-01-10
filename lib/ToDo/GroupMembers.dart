import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class GroupMembersScreen extends StatelessWidget {
  final String groupId;

  GroupMembersScreen(this.groupId);

  String GroupId = '-Nnj18_s2Sshbe2z_5KY';
  String CurrentUserId = FirebaseAuth.instance.currentUser!.uid;

  Future<void> removeMember(String groupId, String memberId, currentUserId) async {
    try {
      DatabaseReference groupRef = FirebaseDatabase.instance.ref('groups').child(groupId);

      DataSnapshot snapshot = await groupRef.child('adminId').get();
      String adminId = snapshot.value.toString();

      if (adminId == currentUserId) {
        await groupRef.child('members').child(memberId).remove();
        print('Member removed successfully');
      } else {
        print('Current user is not authorized to remove members');
      }
    } catch (error) {
      print('Error removing member: $error');
    }
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.blueGrey[900],
        title: Text('Group Members'),
      ),
      body: FutureBuilder(
        future: FirebaseDatabase.instance.ref('groups').child(groupId).get(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasData) {
            final dataSnapshot = snapshot.data! as DataSnapshot;
            Map<dynamic, dynamic> groupData = dataSnapshot.value as Map<dynamic, dynamic>;
            Map<dynamic, dynamic> membersData = groupData['members'] ?? {};

            List<String> stringMemberIds = membersData.keys.cast<String>().toList();

            return Padding(
              padding: EdgeInsets.fromLTRB(12, 14, 12, 12),
              child: ListView.builder(
                itemCount: stringMemberIds.length,
                itemBuilder: (context, index) {
                  bool isAdmin = groupData['admins'] != null &&
                      groupData['admins'][stringMemberIds[index]] != null;
                  return GestureDetector(
                   onLongPress: () {
                    showDialog(context: context, builder: (context){
                      return AlertDialog(
                        backgroundColor: Colors.transparent,
                        content: GestureDetector(
                          onTap: (){
                            String memberId = stringMemberIds[index];
                            removeMember(GroupId,memberId, CurrentUserId);
                          },
                          child: Icon(Icons.delete_forever,
                          color: Colors.white,
                          size: 34,),
                        ),
                      );
                    });
                     },
                    child: Container(
                      margin: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: isAdmin? Colors.blueGrey[800] : Colors.blueGrey[700],
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: ListTile(
                        title: FutureBuilder(
                          future: FirebaseDatabase.instance
                              .ref('users')
                              .child(stringMemberIds[index])
                              .child('username')
                              .get(),
                          builder: (context, snapshot) {
                            if (snapshot.connectionState == ConnectionState.waiting) {
                              return Text(
                                'Loading...',
                                style: TextStyle(color: Colors.white),
                              );
                            } else if (snapshot.hasData) {
                              final dataSnapshot = snapshot.data! as DataSnapshot;
                              String username = dataSnapshot.value.toString();

                              if (isAdmin) {
                                return Text(
                                  '$username (Admin)',
                                  style: TextStyle(color: Colors.white),
                                );
                              } else {
                                return Text(
                                  username,
                                  style: TextStyle(color: Colors.white),
                                );
                              }
                            } else {
                              return Text(
                                'No member',
                                style: TextStyle(color: Colors.white),
                              );
                            }
                          },
                        ),
                      ),
                    ),
                  );
                },
              ),
            );
          } else {
            return Center(child: Text('No members'));
          }
        },
      ),
    );
  }
}
