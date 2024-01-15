import 'package:firebase_database/firebase_database.dart';
import 'package:intl/intl.dart';

class TodoService {
  final DatabaseReference _database = FirebaseDatabase.instance.ref();
  final DatabaseReference usersRef= FirebaseDatabase.instance.ref('users');

  Future<DatabaseEvent> getTodosSnapshot(String userId) async {
    return await _database.child('todos/$userId').once();
  }

  Future<DatabaseEvent> getUserSnapshot(String username) async {
    return await usersRef.child('users/$username').once();
  }

  Future<void> addTodo(String userId, String assignedUserId, String task) async {
    try {
      DataSnapshot userSnapshot = await usersRef.child(assignedUserId).child('username').get();
      String assignedMemberName = userSnapshot.value.toString();

      await _database.child('todos/$userId').push().set({
        'task': task,
        'assignedUserId': assignedUserId,
        'assignedMemberName': assignedMemberName,
        'completed': false,
        'created_at': DateFormat.MMMEd().format(DateTime.now()),
      });
    } catch (error) {
      print('Error adding todo: $error');
    }
  }

  Future<void> updateTodo(
      String userId, String todoId, bool completed) async {
    await _database.child('todos/$userId/$todoId').update({
      'completed': completed,
    });
  }

  Future<void> deleteTodo(String userId, String todoId) async {
    await _database.child('todos/$userId/$todoId').remove();
  }
}







