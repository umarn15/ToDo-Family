import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';

class User {
  final DatabaseReference usersRef= FirebaseDatabase.instance.ref('users');
  final String userId;
  final String username; // Assuming you have a username for the user

  User({
    required this.userId,
    required this.username,
  });

  factory User.fromDocumentSnapshot({required DocumentSnapshot doc}) {
    final data = doc.data() as Map<String, dynamic>;
    return User(
      userId: doc.id,
      username: data['username'] ?? '', // Replace 'username' with your field name
    );
  }
}

class Todo {
  final String taskId;
  final String task;
  bool completed;
  final String createdAt;
  final String userId; // Reference to the user associated with this todo

  Todo({
    required this.taskId,
    required this.task,
    required this.completed,
    required this.createdAt,
    required this.userId,
  });

  factory Todo.fromDocumentSnapshot({required DocumentSnapshot doc}) {
    final data = doc.data() as Map<String, dynamic>;
    return Todo(
      taskId: doc.id,
      task: data['task'] ?? '',
      completed: data['completed'] ?? false,
      createdAt: data['created_at'] ?? '',
      userId: data['user_id'] ?? '', // Replace 'user_id' with your field name
    );
  }
}

class DBStream {
  FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<User> getCurrentUser(String uid) {
    return _firestore
        .collection('users')
        .doc(uid)
        .snapshots()
        .map((docSnapshot) => User.fromDocumentSnapshot(doc: docSnapshot));
  }

  Stream<Todo> getCurrentTodoGroup(String groupId) {
    return _firestore
        .collection('todo_groups')
        .doc(groupId)
        .snapshots()
        .map((docSnapshot) => Todo.fromDocumentSnapshot(doc: docSnapshot));
  }
}
