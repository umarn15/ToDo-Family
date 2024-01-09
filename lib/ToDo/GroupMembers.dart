import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class GroupMembersScreen extends StatelessWidget {
  final String groupId;

  GroupMembersScreen(this.groupId);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Group Members'),
      ),
      body: FutureBuilder(
        future: FirebaseDatabase.instance
            .ref('groups')
            .child(groupId)
            .child('members')
            .get(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasData) {
            final databaseEvent = snapshot.data! as DatabaseEvent;
            Map<dynamic, dynamic> membersData = databaseEvent.snapshot.value as Map<dynamic, dynamic>;
            List<dynamic> memberIds = membersData.keys.toList();
            List<String> stringMemberIds = memberIds.cast<String>(); // Cast to List<String>

            return ListView.builder(
              itemCount: stringMemberIds.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: FutureBuilder(
                    future: FirebaseDatabase.instance
                        .ref('users')
                        .child(stringMemberIds[index])
                        .child('username')
                        .once(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Text('Loading...');
                      } else if (snapshot.hasData) {
                        final dataSnapshot = snapshot.data! as DataSnapshot;
                        return Text(dataSnapshot.value.toString());
                      } else {
                        return Text('No username');
                      }
                    },
                  ),
                );
              },
            );
          } else {
            return Center(child: Text('No members'));
          }
        },
      ),
    );
  }
}
