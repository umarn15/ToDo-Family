import 'package:firebase_database/firebase_database.dart';
import 'package:intl/intl.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class TodoService {
  final DatabaseReference _database = FirebaseDatabase.instance.ref('Todos');
  final DatabaseReference usersRef= FirebaseDatabase.instance.ref('users');
  final DatabaseReference database = FirebaseDatabase.instance.ref();

  Future<DatabaseEvent> getTodosSnapshot() async {
    return await _database.child('todos').once();
  }

  Future<DatabaseEvent> getUserSnapshot(String username) async {
    return await usersRef.child('users/$username').once();
  }

  Future<void> addTodo(String assignedUserId, String task, String groupId, String groupName) async {
    try {
      DataSnapshot userSnapshot = await usersRef.child(assignedUserId).child('username').get();
      String assignedMemberName = userSnapshot.value.toString();

      await _database.child('todos').push().set({
        'task': task,
        'assignedUserId': assignedUserId,
        'assignedMemberName': assignedMemberName,
        'completed': false,
        'created_at': DateFormat.MMMEd().format(DateTime.now()),
        'groupId': groupId,
        'groupName': groupName,
      });
    } catch (error) {
      print('Error adding todo: $error');
    }
  }

  Future<void> updateTodo(
   String userId, String todoId, bool completed,) async {
    await _database.child('todos/$todoId').update({
      'completed': completed,
    });
  }

  Future<void> deleteTodo(String userId, String todoId) async {
    await _database.child('todos/$todoId').remove();
  }
}









