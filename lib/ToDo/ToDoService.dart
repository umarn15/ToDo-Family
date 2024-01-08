import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:intl/intl.dart';

class TodoService {
  final DatabaseReference _database = FirebaseDatabase.instance.ref();
  final DatabaseReference usersRef= FirebaseDatabase.instance.ref('users');

  final CollectionReference _todosCollection =
  FirebaseFirestore.instance.collection('todos');
  final CollectionReference _usersCollection =
  FirebaseFirestore.instance.collection('users');

  // Get todos snapshot for a specific user
  Future<DatabaseEvent> getTodosSnapshot(String userId) async {
    return await _database.child('todos/$userId').once();
  }

  Future<DatabaseEvent> getUserSnapshot(String username) async {
    return await usersRef.child('users/$username').once();
  }
  // Add a todo for a specific user
  Future<void> addTodo(String userId, String task) async {
    await _database.child('todos/$userId').push().set({
      'task': task,
      'completed': false,
      'created_at': DateFormat.MMMEd().format(DateTime.now()),
    });
  }

  // Update a todo's completion status for a specific user
  Future<void> updateTodo(
      String userId, String todoId, bool completed) async {
    await _database.child('todos/$userId/$todoId').update({
      'completed': completed,
    });
  }

  // Delete a todo for a specific user
  Future<void> deleteTodo(String userId, String todoId) async {
    await _database.child('todos/$userId/$todoId').remove();
  }
}







