import 'package:firebase_database/firebase_database.dart';

class ToDoDataBase {
  List<Map<String, dynamic>> toDoList = []; // Define toDoList as a property of the class

  final databaseReference = FirebaseDatabase.instance.reference().child('todoList');

  void createInitialData() {
    // Create initial data in Firebase Realtime Database
    databaseReference.set({
      'task1': {"name": "Make Tutorial", "completed": false},
      'task2': {"name": "Do Exercise", "completed": false},
    });
  }

  Future loadData() async {
    DatabaseEvent dataSnapshot = await databaseReference.once();
    Map<dynamic, dynamic>? data = dataSnapshot.snapshot as Map<dynamic, dynamic>?;

    if (data != null) {
      toDoList = [];
      data.forEach((key, value) {
        toDoList.add({
          'name': value['name'],
          'completed': value['completed'],
        });
      });
    }
  }

  void updateDataBase(List<Map<String, dynamic>> toDoList) {
    Map<String, dynamic> updatedData = {};
    toDoList.asMap().forEach((index, task) {
      updatedData['task${index + 1}'] = {
        'name': task['name'],
        'completed': task['completed'],
      };
    });
    databaseReference.set(updatedData);
  }
}





