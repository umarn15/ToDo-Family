import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class editTask extends StatefulWidget {
  final String task;
  final String taskId;
  const editTask({super.key, required this.task, required this.taskId});

  @override
  State<editTask> createState() => _editTaskState();
}

class _editTaskState extends State<editTask> {
  final DatabaseReference database = FirebaseDatabase.instance.ref('Todos');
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
            color: Colors.white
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
               onPressed: (){
                 if(editController.text.isNotEmpty){
                   edittask();
                 } else if(editController.text.isEmpty){
                   return;
                 }
                 Navigator.pop(context);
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
}
