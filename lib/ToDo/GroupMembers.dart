import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

class GroupMembersScreen extends StatefulWidget {
  final String groupId;

  GroupMembersScreen(this.groupId,);

  @override
  State<GroupMembersScreen> createState() => _GroupMembersScreenState();
}

class _GroupMembersScreenState extends State<GroupMembersScreen> {
  String currentUserId = FirebaseAuth.instance.currentUser!.uid;

   String groupToken = '';

  @override
  void initState() {
    super.initState();
    getGroupToken();
  }

  Future<void> getGroupToken() async {
    try {
      DataSnapshot tokenSnapshot = await FirebaseDatabase.instance
          .ref('groups')
          .child(widget.groupId)
          .child('token')
          .get();

      setState(() {
        groupToken = tokenSnapshot.value.toString();
      });
    } catch (error) {
      print('Error getting group token: $error');
    }
  }

  Future<void> removeMember(String groupId, String memberId, String currentUserId) async {
    try {
      DatabaseReference groupRef = FirebaseDatabase.instance.ref('groups').child(groupId);

      DataSnapshot snapshot = await groupRef.child('admins').child(currentUserId).get();
      bool isAdmin = snapshot.value != null && snapshot.value == true;

      if (isAdmin) {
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
        title:
            Text('Group Members'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children:[
        Padding(
          padding: EdgeInsets.only(top: 12, bottom: 8, left: 16, right: 6),
          child: Text('Group code: $groupToken',
            style: TextStyle(
                color: Colors.white,
                fontSize: 17
            ),),
        ),
            FutureBuilder(
            future: Future.wait([
              FirebaseDatabase.instance
                  .ref('groups')
                  .child(widget.groupId)
                  .child('members')
                  .get(),
              FirebaseDatabase.instance
                  .ref('groups')
                  .child(widget.groupId)
                  .child('admins')
                  .get(),
            ]),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Text('Loading...',
                    style: TextStyle(color: Colors.white));
              } else if (snapshot.hasData) {
                final membersSnapshot = snapshot.data![0] as DataSnapshot;
                final adminsSnapshot = snapshot.data![1] as DataSnapshot;

                Map<dynamic, dynamic> membersData =
                membersSnapshot.value as Map<dynamic, dynamic>;
                Map<dynamic, dynamic> adminsData =
                adminsSnapshot.value as Map<dynamic, dynamic>;
                List<dynamic> memberIds = membersData.keys.toList();
                List<String> stringMemberIds = memberIds.cast<String>();

                return Padding(
                  padding: EdgeInsets.fromLTRB(12, 14, 12, 12),
                  child: ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: stringMemberIds.length,
                    itemBuilder: (context, index) {
                      bool isAdmin = adminsData.containsKey(stringMemberIds[index]);
                return GestureDetector(
                        onLongPress: () {
                          showDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                backgroundColor: Colors.transparent,
                                content: GestureDetector(
                                  onTap: () {
                                    String memberId = stringMemberIds[index];
                                    removeMember(widget.groupId, memberId, currentUserId);
                                    Navigator.pop(context);
                                  },
                                  child: Icon(Icons.delete_forever,
                                  color: Colors.white,
                                  size: 30,),
                                ),
                              );
                            },
                          );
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
                         bool isCurrentUser = FirebaseAuth.instance.currentUser!.uid == stringMemberIds[index];


                                  if (isAdmin && isCurrentUser) {
                                    return Text(
                                      '$username (Admin) (You)',
                                      style: TextStyle(color: Colors.white),
                                    );
                                  } else if (isAdmin) {
                                    return Text(
                                      '$username (Admin)',
                                      style: TextStyle(color: Colors.white),
                                    );
                                  } else if (isCurrentUser) {
                                    return Text(
                                      '$username (You)',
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
                return Center(child: Text('No members',
                style: TextStyle(
                  color: Colors.white
                ),));
              }
            },
          ),
     ] ),
      ),
    );
  }
}

