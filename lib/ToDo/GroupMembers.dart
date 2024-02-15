import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:untitled/ToDo/homescreen.dart';
import 'package:flutter/services.dart';
import 'dart:async';

class GroupMembersScreen extends StatefulWidget {
  final String groupId;
  final String changeName;
  final Future<void> Function() fetchtodos;
  final Future<void> Function() fetchGroupDetails;

  GroupMembersScreen(this.groupId, this.fetchtodos, this.changeName, this.fetchGroupDetails);

  @override
  State<GroupMembersScreen> createState() => _GroupMembersScreenState();
}

class _GroupMembersScreenState extends State<GroupMembersScreen> {
  String currentUserId = FirebaseAuth.instance.currentUser!.uid;
  final DatabaseReference groupsRef = FirebaseDatabase.instance.ref('groups');
  late TextEditingController editController;
  StreamSubscription<DatabaseEvent>? subscription;

   String groupToken = '';
   String groupName = '';
   bool reload = false;
   bool loading = false;

  @override
  void initState() {
    super.initState();
    getGroupToken();
    getGroupName();
    editController = TextEditingController(text: widget.changeName);
  }

  @override
  void dispose() {
    subscription!.cancel();
    super.dispose();
  }

  Future<void> getGroupName() async {
    try {
      DataSnapshot nameSnapshot = await FirebaseDatabase.instance.ref('groups').child(widget.groupId).child('groupName').get();

      setState(() {
        groupName = nameSnapshot.value.toString();
      });
    } catch (error) {
      print('Error getting group name: $error');
    }
  }

  Future<void> getGroupToken() async {
    try {
      DataSnapshot tokenSnapshot = await FirebaseDatabase.instance.ref('groups').child(widget.groupId).child('token').get();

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

  Future<void> exitGroup(String groupId, String memberId) async {
    DatabaseReference groupRef = FirebaseDatabase.instance.ref('groups').child(groupId);

    await groupRef.child('members').child(memberId).remove();
  }

  Future<void> deleteGroup(String groupId) async {
    DatabaseReference groupRef = FirebaseDatabase.instance.ref('groups').child(groupId);

    await groupRef.remove();
  }

  Future<void> editName() async {
    if (editController.text.isNotEmpty) {
      setState(() {
        loading = true;
      });
      try {
        DatabaseReference groupReference = groupsRef.child(widget.groupId);

        subscription = groupReference.onValue.listen((event) async {
          if (event.snapshot.exists) {
            await groupReference.update({
              'groupName': editController.text,
            });

            setState(() {
              loading = false;
            });

          } else {

          }
        });
      } catch (error, stacktrace) {
        print('Error $error $stacktrace');
      }
    }
  }


  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          leading: reload? SizedBox() : GestureDetector(
              onTap: (){
                Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)
                => HomeScreen()), (route) => false);
              },
              child: Icon(Icons.arrow_back,
                color: Colors.white,)),
          backgroundColor: Colors.blueGrey[900],
          title: Text(groupName),
            actions: [
              IconButton(onPressed: (){
                showDialog(context: context, builder: (context){
                  return AlertDialog(
                    backgroundColor: Colors.blueGrey[800],
                    title: Text('Edit group name',
                    style: TextStyle(
                      color: Colors.white
                    ),),
                    content: // loading? Center(child: CircularProgressIndicator(
                   //   color: Colors.white,
                  //  )) :
                    Padding(
                      padding: const EdgeInsets.all(6.0),
                      child: TextField(
                        cursorColor: Colors.white,
                        style: TextStyle(
                            color: Colors.white
                        ),
                        controller: editController,
                        decoration: InputDecoration(
                          enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(
                                  12),
                              borderSide: BorderSide(
                                  color: Colors.blueGrey)
                          ),
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(
                                  12),
                              borderSide: BorderSide(
                                  color: Colors.blueGrey)
                          ),),
                      ),
                    ),
                    actions: [
                      TextButton(onPressed: (){
                        Navigator.pop(context);
                      }, child: Text('Cancel',style: TextStyle(
                        color: Colors.white
                      ),)),
                      TextButton(onPressed: (){
                        editName();
                        setState(() {
                          getGroupName();
                       // group name with phone back button not updating in real time   widget.fetchGroupDetails;
                        });
                        Navigator.pop(context);
                      }, child: Text('Done',
                      style: TextStyle(color: Colors.white),))
                    ],
                  );
                });
              }, icon: Icon(Icons.edit)),
              IconButton(onPressed: (){
                          showDialog(context: context, builder: (context){
                            return AlertDialog(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(18)
                              ),
                              backgroundColor: Colors.blueGrey[900],
                              content: Text('Exit group?',
                                style: TextStyle(
                                    fontSize: 20,
                                    color: Colors.white
                                ),),
                              actions: [
                                TextButton(onPressed: (){
                                  Navigator.pop(context);
                                }, child: Text('No',
                                  style: TextStyle(
                                      color: Colors.grey[300],
                                      fontSize: 16
                                  ),)),
                                TextButton(onPressed: () async {
                                  DatabaseReference groupRef = FirebaseDatabase.instance.ref('groups').child(widget.groupId);
                                  DataSnapshot snapshot = await groupRef.child('admins').child(currentUserId).get();
                                  bool admin = snapshot.value != null && snapshot.value == true;
                                  String memberId = FirebaseAuth.instance.currentUser!.uid;
                                 if(admin){
                                     deleteGroup(widget.groupId);
                                     Navigator.pushAndRemoveUntil(context,
                                         MaterialPageRoute(
                                             builder: (context) => HomeScreen()), (
                                             route) => false);
                                     widget.fetchtodos;
                                 } else {
                                     exitGroup(widget.groupId, memberId);
                                     Navigator.pushAndRemoveUntil(context,
                                         MaterialPageRoute(
                                             builder: (context) => HomeScreen()), (
                                             route) => false);
                                     widget.fetchtodos;
                                 }  }, child: Text('Yes',
                                  style: TextStyle(
                                      color: Colors.grey[300],
                                      fontSize: 16
                                  ),))
                              ],
                            );
                          });
                        }, icon: Icon(Icons.exit_to_app_rounded)),
              IconButton(onPressed: (){
                showDialog(context: context, builder: (context){
                  return AlertDialog(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18)
                    ),
                    backgroundColor: Colors.blueGrey[900],
                    content: Text('Are you sure you want delete this group?',
                      style: TextStyle(
                          fontSize: 20,
                          color: Colors.white
                      ),),
                    actions: [
                      TextButton(onPressed: (){
                        Navigator.pop(context);
                      }, child: Text('No',
                        style: TextStyle(
                            color: Colors.grey[300],
                            fontSize: 16
                        ),)),
                      TextButton(onPressed: () async {
                     DatabaseReference groupRef = FirebaseDatabase.instance.ref('groups').child(widget.groupId);
                        DataSnapshot snapshot = await groupRef.child('admins').child(currentUserId).get();
                        bool admin = snapshot.value != null && snapshot.value == true;
                     //   bool noAdmin = snapshot.value == null && snapshot.value == false;
                        if(admin) {
                          deleteGroup(widget.groupId);
                          Navigator.pushAndRemoveUntil(context,
                              MaterialPageRoute(
                                  builder: (context) => HomeScreen()), (
                                  route) => false);
                          widget.fetchtodos;
                        } else {
                          Navigator.pop(context);
                          showDialog(context: context, builder: (context){
                            return AlertDialog(
                              backgroundColor: Colors.blueGrey[800],
                              content: Text('You are not authorized to perform this task',
                                style: TextStyle(
                                    color: Colors.white
                                ),),
                              actions: [
                                TextButton(onPressed: (){
                                  Navigator.pop(context);
                                }, child: Text('Ok',
                                  style: TextStyle(
                                      color: Colors.white
                                  ),))
                              ],
                            );
                          });
                        } }, child: Text('Yes',
                        style: TextStyle(
                            color: Colors.grey[300],
                            fontSize: 16
                        ),))
                    ],
                  );
                });
              }, icon: Icon(Icons.delete))
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children:[
          Padding(
            padding: EdgeInsets.only(top: 12, bottom: 8, left: 16, right: 6),
            child: Row(
              children: [
                Text('Group code: $groupToken',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 17
                  ),),
                SizedBox(width: 6,),
                InkWell(
                    onTap: () async {
                      await Clipboard.setData(ClipboardData(text: groupToken));
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Copied'),
                        duration: Duration(seconds: 2))
                      );
                    },
                    child: Icon(Icons.copy, color : Colors.white))
              ],
            ),
          ),
              FutureBuilder(
              future: Future.wait([
                FirebaseDatabase.instance.ref('groups').child(widget.groupId).child('members').get(),
                FirebaseDatabase.instance.ref('groups').child(widget.groupId).child('admins').get(),
              ]),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator(
                    color: Colors.white,
                  ));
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
                                      showDialog(context: context, builder: (context){
                                        return AlertDialog(
                                          shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(18)
                                          ),
                                          backgroundColor: Colors.blueGrey[900],
                                          content: Text('Remove member?',
                                            style: TextStyle(
                                                fontSize: 20,
                                                color: Colors.white
                                            ),),
                                          actions: [
                                            TextButton(onPressed: (){
                                              Navigator.pop(context);
                                            }, child: Text('No',
                                              style: TextStyle(
                                                  color: Colors.grey[300],
                                                  fontSize: 16
                                              ),)),
                                            TextButton(onPressed: () async {
                            DatabaseReference groupRef = FirebaseDatabase.instance.ref('groups').child(widget.groupId);
                            DataSnapshot snapshot = await groupRef.child('admins').child(currentUserId).get();
                                              bool admin = snapshot.value != null && snapshot.value == true;
                                              if(admin) {
                                                String memberId = stringMemberIds[index];
                                                removeMember(
                                                    widget.groupId, memberId,
                                                    currentUserId);
                                                Navigator.pushAndRemoveUntil(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            GroupMembersScreen(
                                                                widget.groupId,
                                                            widget.fetchtodos,
                                                            widget.changeName,
                                                            widget.fetchGroupDetails)), (
                                                    route) => false);
                                                reload = true;
                                                ScaffoldMessenger.of(context).showSnackBar(
                                                  SnackBar(content: Text('Member removed successfully'),
                                                  duration: Duration(
                                                    seconds: 2
                                                  ),)
                                                );
                                                widget.fetchtodos;
                                              } else {
                                                Navigator.pop(context);
                                                showDialog(context: context, builder: (context){
                                                  return AlertDialog(
                                                    backgroundColor: Colors.blueGrey[800],
                                                    content: Text('You are not authorized to remove members',
                                                    style: TextStyle(
                                                      color: Colors.white
                                                    ),),
                                                    actions: [
                                                      TextButton(onPressed: (){
                                                        Navigator.pop(context);
                                                      }, child: Text('Ok',
                                                      style: TextStyle(
                                                        color: Colors.white
                                                      ),))
                                                    ],
                                                  );
                                                });
                                              }
                                              }, child: Text('Yes',
                                              style: TextStyle(
                                                  color: Colors.grey[300],
                                                  fontSize: 16
                                              ),))
                                          ],
                                        );
                                      });
                                    },
                    child: Container(
                            margin: EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: isAdmin? Colors.blueGrey[800] : Colors.blueGrey[700],
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: ListTile(
                              title: FutureBuilder(
                                future: FirebaseDatabase.instance
                                    .ref('users').child(stringMemberIds[index]).child('username').get(),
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
      ),
    );
  }
}

