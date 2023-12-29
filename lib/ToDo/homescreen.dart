import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

class homescreen extends StatefulWidget {
  const homescreen({Key? key}) : super(key: key);

  @override
  State<homescreen> createState() => _homescreenState();
}

class _homescreenState extends State<homescreen> {
  final DatabaseReference _database = FirebaseDatabase.instance.ref().child('tasks');
  TextEditingController _taskController = TextEditingController();
  List<String> tasks = [];

  @override
  void initState() {
    super.initState();
    _database.onValue.listen((event) {
      final tasksMap = event.snapshot.value as Map<dynamic, dynamic>?;

      if (tasksMap != null) {
        setState(() {
          tasks = tasksMap.values.map<String>((value) => value['taskName'] as String).toList();
        });
      }
    });
  }

  @override
  void dispose() {
    _taskController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[400],
      appBar: AppBar(
        backgroundColor: Colors.blueGrey[900],
        title: Text('To Do Family'),
        elevation: 0,
      ),
      body: Padding(
        padding: EdgeInsets.fromLTRB(12,18,12,12),
        child: ListView.builder(
          itemCount: tasks.length,
          itemBuilder: (context, index) {
            return Container(
              margin: EdgeInsets.all(6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.blueGrey[700]
              ),
              child: ListTile(
                title: Text(tasks[index],
                style: TextStyle(
                  color: Colors.white
                ),),
                // Other ListTile properties or onTap action can be added here
              ),
            );
          },
        ),
      ),
      floatingActionButton: Padding(
        padding: EdgeInsets.only(bottom: 18.0),
        child: FloatingActionButton(
          backgroundColor: Colors.white,
          onPressed: () {
            _showAddTaskDialog();
          },
          child: Icon(
            Icons.add,
            color: Colors.black,
          ),
        ),
      ),
    );
  }

  void _showAddTaskDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Add Task"),
          content: TextField(
            controller: _taskController,
            decoration: InputDecoration(
              hintText: "Enter task",
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: Text("Cancel"),
              onPressed: () {
                _taskController.clear();
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: Text("Add"),
              onPressed: () {
                _createTask(_taskController.text);
                _taskController.clear();
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  void _createTask(String task) {
    // Upload the task to Firebase Realtime Database
    _database.push().set({'taskName': task});

    // Optionally, you can update the local list of tasks immediately
    setState(() {
      tasks.add(task);
    });
  } }


