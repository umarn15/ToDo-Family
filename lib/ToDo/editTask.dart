import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:untitled/Auth/AuthService.dart';

class editTask extends StatefulWidget {
  final String task;
  final String taskId;
  final String groupId;
  const editTask({super.key, required this.task, required this.taskId, required this.groupId,});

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
    // TODO: implement initState
    super.initState();
    editController = TextEditingController(text: widget.task);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white10,
      appBar: AppBar(
        elevation: 0.0,
        backgroundColor: Colors.blueGrey[900],
        title: Text('Edit task'),
      ),
   body: SingleChildScrollView(
     child: Column(
       children: [
         Padding(
            padding: const EdgeInsets.all(18.0),
            child: TextField(
            cursorColor: Colors.white,
            autofocus: true,
            style: TextStyle(
            color: Colors.white,
                fontSize: 17
            ),
            controller: editController,
            maxLength: 25000,
            maxLines: null,
              decoration: InputDecoration(
                  border: InputBorder.none,
                  counterText: '',
              ),
          //  decoration: InputDecoration(
          //  enabledBorder: OutlineInputBorder(
          //  borderRadius: BorderRadius.circular(
         //   12),
         //   borderSide: BorderSide(
          //  color: Colors.blueGrey)
         //   ),
         //   focusedBorder: OutlineInputBorder(
         //   borderRadius: BorderRadius.circular(
         //   12),
         //   borderSide: BorderSide(
         //   color: Colors.blueGrey)
          //  ),),
            ),),
         Padding(
           padding:EdgeInsets.fromLTRB(330, 10, 20,0),
           child: ElevatedButton(
               onPressed: () async {
                 if(await isAdmin(widget.groupId) && editController.text.isNotEmpty){
                   edittask();
                   Navigator.pop(context);
                 } else if(editController.text.isEmpty){
                   return;
                 } else {
                   noEditTask();
                 }
               },
               child: Icon(Icons.done,
                   size: 28,
                   color: Colors.blueGrey.shade800),
               style: ElevatedButton.styleFrom(
                   shape: CircleBorder(),
                   fixedSize: Size(52, 52),
                   backgroundColor: Colors.white )),
         ),
       ],
     ),
   ),
    );
  }

  Future<void> edittask() async {
    if (editController.text.isNotEmpty) {
      //  setState(() {
      //    loading = true;
      //  });
      try {

        await database.child('todos').child(widget.taskId).update({
          'task': editController.text,
        });

       // setState(() {
       //   widget.task = editController.text;
     //   });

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

  void noEditTask(){
    showDialog(context: context, builder: (context){
      return AlertDialog(
        backgroundColor: Colors.blueGrey[800],
        content: Text('You can\'t edit this task since you did not assign it, you can still tick the checkbox if its assigned to you',style: TextStyle(
            color: Colors.white,
            fontSize: 18
        ),),
        actions: [
          TextButton(onPressed: (){
            Navigator.pop(context);
          }, child: Text('Ok',style: TextStyle(
              color: Colors.white,
              fontSize: 18
          ),))
        ],
      );
    });
  }
}
