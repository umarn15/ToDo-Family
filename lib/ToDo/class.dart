import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

class ToDoDataBase {
  List<Map<String, dynamic>> toDoList = [];
  final FirebaseAuth _auth = FirebaseAuth.instance;
  late User? _user;// Define toDoList as a property of the class

  final databaseReference = FirebaseDatabase.instance.ref().child('todoList');

  Future<void> initializeUser() async {
    _user = _auth.currentUser;
    if (_user == null) {
      // Handle scenario where user is not authenticated
    } else {
      await loadDataIfNeeded(); // Load tasks if they exist
    }
  }

  Future<void> loadDataIfNeeded() async {
    if (toDoList.isEmpty) {
      await loadData(); // Load tasks only if not already loaded
    }
  }

  void createInitialDataIfNeeded() {
    if (toDoList.isEmpty) {
      createInitialData(); // Create initial tasks only if not already created
    }
  }

  void createInitialData() {
    // Create initial data for a specific user in Firebase Realtime Database
    getUserTasksRef().set({
      'task1': {"name": "Make Tutorial", "completed": false},
      'task2': {"name": "Do Exercise", "completed": false},
    });
  }

  String getUserUID() {
    return _user?.uid ?? '';
  }

  DatabaseReference getUserTasksRef() {
    return FirebaseDatabase.instance.reference().child('users').child(getUserUID()).child('tasks');
  }

  void updateUserTasks(List<Map<String, dynamic>> userTasks) {
    getUserTasksRef().set(userTasks);
  }

  Future<List<Map<String, dynamic>>> loadUserTasks() async {
    DatabaseEvent dataSnapshot = await getUserTasksRef().once();

    if (dataSnapshot.snapshot != null) {
      Map<dynamic, dynamic>? data = dataSnapshot.snapshot as Map<dynamic, dynamic>?;

      if (data != null) {
        List<Map<String, dynamic>> userTasks = [];
        data.forEach((key, value) {
          userTasks.add({
            'name': value['name'],
            'completed': value['completed'],
          });
        });
        return userTasks;
      }
    }
    return [];
  }

  Future loadData() async {
    DataSnapshot dataSnapshot = await databaseReference.once() as DataSnapshot;

    if (dataSnapshot.value != null && dataSnapshot.value is Map<dynamic, dynamic>) {
      Map<dynamic, dynamic> data = dataSnapshot.value as Map<dynamic, dynamic>;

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





