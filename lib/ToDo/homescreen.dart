import 'package:flutter/material.dart';
import 'package:untitled/ToDo/DialogBox.dart';
import 'package:untitled/ToDo/File.dart';
import 'package:untitled/ToDo/class.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  ToDoDataBase db = ToDoDataBase();


  @override
  void initState() {
    super.initState();
    initializeUserData();
    loadToDoList();
  }

  Future<void> initializeUserData() async {
    await db.initializeUser(); // Initialize user
    List<Map<String, dynamic>> userTasks = await db.loadUserTasks();
    if (userTasks.isEmpty) {
      db.createInitialData(); // Create initial tasks if empty
      userTasks = await db.loadUserTasks(); // Reload tasks after creation
    }
    setState(() {
      db.toDoList = userTasks;
    });
  }

  Future<void> loadToDoList() async {
    List<Map<String, dynamic>> toDoList = await db.loadData();
    if (toDoList.isEmpty) {
      db.createInitialData();
    }
    setState(() {
      db.toDoList = toDoList;
    });
  }




  void updateTaskCompleted(bool value, int index) {
    setState(() {
      db.toDoList[index]['completed'] = value;
    });
    db.updateDataBase(db.toDoList); // Pass the updated list to updateDataBase
  }

  // text controller
  final _controller = TextEditingController();

  // checkbox was tapped
  void checkBoxChanged(bool? value, int index) {
    setState(() {
      db.toDoList[index]['completed'] = !(db.toDoList[index]['completed'] ?? false);
    });
    db.updateDataBase(db.toDoList);
  }

  // save new task
  void saveNewTask() {
    setState(() {
      db.toDoList.add({
        'name': _controller.text,
        'completed': false,
      });
      _controller.clear();
    });
    Navigator.of(context).pop();
    db.updateDataBase(db.toDoList);
  }

  // create a new task
  void createNewTask() {
    showDialog(
      context: context,
      builder: (context) {
        return DialogBox(
          controller: _controller,
          onSave: saveNewTask,
          onCancel: () => Navigator.of(context).pop(),
        );
      },
    );
  }

  // delete task
  void deleteTask(int index) {
    setState(() {
      db.toDoList.removeAt(index);
    });
    db.updateDataBase(db.toDoList);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        title: Text('TO DO'),
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: createNewTask,
        child: Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: db.toDoList.length,
        itemBuilder: (context, index) {
          return ToDoTile(
            taskName: db.toDoList[index]['name'],
            taskCompleted: db.toDoList[index]['completed'],
            onChanged: (value) => updateTaskCompleted(value!, index),
            deleteFunction: (context) => deleteTask(index),
          );
        },
      ),
    );
  }
}


