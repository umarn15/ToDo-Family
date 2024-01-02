import 'dart:collection';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:untitled/Auth/AuthService.dart';
import 'package:untitled/ToDo/ToDoService.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AuthService _auth = AuthService();
  final TodoService _todoService = TodoService();
  late List<Todo> _todos = [];
  final DatabaseReference _database = FirebaseDatabase.instance.ref();
  bool loading = false;

  @override
  void initState() {
    super.initState();
    fetchTodos();
  }

  Future<void> fetchTodos() async {
    if (!mounted) return; // Check if the widget is mounted

    setState(() {
      loading = true;
    });

    try {
      final event = await _database.child(FirebaseAuth.instance.currentUser!.uid).once();
      if (event.snapshot.value != null) {
        List<Todo> temp = [];
        Map<dynamic, dynamic> todosMap = event.snapshot.value as Map<dynamic, dynamic>;
        todosMap.forEach((key, value) {
          Todo todo = Todo(
            taskId: key,
            task: value['task'],
            completed: value['completed'],
            createdAt: value['created_at'],
          );
          temp.add(todo);
        });

        if (mounted) {
          setState(() {
            loading = false;
            _todos = temp;
          });
        }
      } else {
        if (mounted) {
          setState(() {
            loading = false;
            _todos = [];
          });
        }
      }
    } catch (error) {
      if (mounted) {
        setState(() {
          loading = false;
        });
      }
      print(error);
    }
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Todo List'),
        actions: [
          IconButton(
            icon: Icon(Icons.exit_to_app),
            onPressed: () {
              _auth.signOut();
            },
          ),
        ],
      ),
      body: loading ? Center(child: Text('No Tasks Found'))
          : ListView.builder(
        itemCount: _todos.length,
        itemBuilder: (BuildContext context, int index) {
          var todo = _todos[index];
          return ListTile(
            title: Text(todo.task), // Access task directly
            trailing: Checkbox(
              value: todo.completed,
              onChanged: (bool? value) {
                _todoService.updateTodo(
                  _auth.getCurrentUser().uid,
                  todo.taskId, // Use taskId instead of 'id'
                  value!,
                );
                fetchTodos();
              },
            ),
            onLongPress: () {
              _todoService.deleteTodo(
                _auth.getCurrentUser().uid,
                todo.taskId, // Use taskId instead of 'id'
              );
              fetchTodos();
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _addTodoDialog(context);
        },
        child: Icon(Icons.add),
      ),
    );
  }

  _addTodoDialog(BuildContext context) {
    TextEditingController _textFieldController = TextEditingController();
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Add Todo'),
          content: TextField(
            controller: _textFieldController,
            decoration: InputDecoration(hintText: "Enter task"),
          ),
          actions: <Widget>[
            TextButton(
              child: Text('CANCEL'),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            TextButton(
              child: Text('ADD'),
              onPressed: () {
                _todoService.addTodo(_auth.getCurrentUser().uid,
                    _textFieldController.text.trim());
                fetchTodos();
                Navigator.pop(context);
              },
            ),
          ],
        );
      },
    );
  }
}

class Todo {
  final String taskId;
  final String task;
  final bool completed;
  final String createdAt;

  Todo({
    required this.taskId,
    required this.task,
    required this.completed,
    required this.createdAt,
  });
}






