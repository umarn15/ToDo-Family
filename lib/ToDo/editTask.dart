import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:untitled/Auth/AuthService.dart';

class editTask extends StatefulWidget {
  final String task;
  final String taskId;
  final String groupId;
  final String memberName;
  final String assignedAt;
  final bool taskCompleted;
  const editTask({Key? key, required this.task, required this.taskId, required this.groupId,
  required this.memberName, required this.assignedAt, required this.taskCompleted}) : super(key: key);

  @override
  State<editTask> createState() => _editTaskState();
}

class _editTaskState extends State<editTask> {
  final AuthService _auth = AuthService();
  final DatabaseReference database = FirebaseDatabase.instance.ref('Todos');
  final DatabaseReference groupsRef = FirebaseDatabase.instance.ref('groups');
  late TextEditingController editController;

  @override
  void initState() {
    super.initState();
    editController = TextEditingController(text: widget.task);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        elevation: 0.0,
        backgroundColor: Colors.blueGrey[900],
        title: Text('Edit task'),
        systemOverlayStyle: SystemUiOverlayStyle(
            statusBarColor: Colors.blueGrey[900],
            systemNavigationBarColor: Colors.black
        ),
        actions: [
          Padding(
            padding:  EdgeInsets.only(right: MediaQuery.of(context).size.width * 0.03),
            child: TextButton(onPressed: (){}, child: Text(widget.memberName,
            style: TextStyle(
              fontSize: MediaQuery.of(context).size.width * 0.04,
              color: Colors.white
            ),)),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(left: MediaQuery.of(context).size.width * 0.4, top: MediaQuery.of(context).size.width * 0.04),
              child: Text('assigned at: ' + widget.assignedAt,
              style: TextStyle(
                color: Colors.white,
                fontSize: MediaQuery.of(context).size.width * 0.035
              ),),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(MediaQuery.of(context).size.width * 0.046,
                  MediaQuery.of(context).size.width * 0.03,
                  MediaQuery.of(context).size.width * 0.05,
                  MediaQuery.of(context).size.width * 0.05),
              child: TextField(
                cursorColor: Colors.white,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: MediaQuery.of(context).size.width * 0.042,
                  decoration: widget.taskCompleted? TextDecoration.lineThrough : TextDecoration.none,
                ),
                controller: editController,
                maxLength: 25000,
                maxLines: null,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  counterText: '',
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                MediaQuery.of(context).size.width * 0.74,
                MediaQuery.of(context).size.width * 0.04,
                MediaQuery.of(context).size.width * 0.04,
                0,
              ),
              child: ElevatedButton(
                onPressed: () async {
                  if (await isAdmin(widget.groupId) && editController.text.isNotEmpty) {
                    edittask();
                    Navigator.pop(context);
                  } else if (editController.text.isEmpty) {
                    return;
                  } else {
                    noEditTask();
                  }
                },
                child: Icon(
                  Icons.done,
                  size: MediaQuery.of(context).size.width * 0.08,
                  color: Colors.blueGrey.shade800,
                ),
                style: ElevatedButton.styleFrom(
                  shape: CircleBorder(),
                  fixedSize: Size(MediaQuery.of(context).size.width * 0.14, MediaQuery.of(context).size.width * 0.14),
                  backgroundColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> edittask() async {
    if (editController.text.isNotEmpty) {
      try {
        await database.child('todos').child(widget.taskId).update({
          'task': editController.text,
        });
      } catch (error, stacktrace) {
        print('Error $error $stacktrace');
      }
    }
  }

  Future<bool> isAdmin(String groupid) async {
    try {
      String currentUserId = _auth.getCurrentUser().uid;
      DatabaseReference groupRef = groupsRef.child(groupid);
      DataSnapshot groupSnapshot = await groupRef.get();

      Map<Object?, Object?> groupData = groupSnapshot.value as Map<Object?, Object?>;

      if (groupData != null && groupData['admins'] != null) {
        Map<Object?, Object?> adminsMap = groupData['admins'] as Map<Object?, Object?>;
        return adminsMap[currentUserId] as bool? ?? false;
      } else {
        return false;
      }
    } catch (error) {
      print('Error checking admin status: $error');
      return false;
    }
  }

  void noEditTask() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.blueGrey[800],
          content: Text(
            'You can\'t edit this task since you did not assign it, you can still tick the checkbox if its assigned to you',
            style: TextStyle(
              color: Colors.white,
              fontSize: MediaQuery.of(context).size.width * 0.045,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                'Ok',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: MediaQuery.of(context).size.width * 0.045,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

