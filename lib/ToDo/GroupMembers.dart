import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class GroupMembersScreen extends StatelessWidget {
  final String groupId;

  GroupMembersScreen(this.groupId);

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
                  return Container(
                    margin: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.blueGrey[700],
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

                            bool isAdmin = groupData['admins'] != null &&
                                groupData['admins'][stringMemberIds[index]] != null;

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
