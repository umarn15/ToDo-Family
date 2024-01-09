import 'dart:async';
import 'dart:collection';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:untitled/Auth/AuthService.dart';
import 'package:untitled/Auth/Login.dart';
import 'package:untitled/Groups/GroupService.dart';
import 'package:untitled/ToDo/ToDoService.dart';
import 'package:untitled/ToDo/groups.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AuthService _auth = AuthService();
  final TodoService _todoService = TodoService();
  List<Todo> _todos = [];
  final DatabaseReference _database = FirebaseDatabase.instance.ref('todos');
  final DatabaseReference usersRef= FirebaseDatabase.instance.ref('users');
  final DatabaseReference groupsRef= FirebaseDatabase.instance.ref('groups');
  final groupController = TextEditingController();
  final joinController  = TextEditingController();

  String existingGroupId = '-NnhF9zoAd5PUdtHiZJ3';
  String token = 'groupToken';


  bool loading = false;

  @override
  void initState() {
    super.initState();
    fetchTodos();
  }

  Future<void> fetchTodos() async {
    if (!mounted) return;
    setState(() {
    loading = true;
    });

    try {
      DatabaseReference reference = _database.child(FirebaseAuth.instance.currentUser!.uid);
      reference.onValue.listen((event) {
        if (event.snapshot.value != null) {
          Map<dynamic, dynamic> todosMap = event.snapshot.value as LinkedHashMap;
          List<Todo> temp = [];

          todosMap.forEach((key, value) {
            Todo todo = Todo(
              taskId: key,
              task: value['task'],
              completed: value['completed'],
              createdAt: value['created_at'],
            );
            temp.add(todo);
            temp.sort((a, b) => a.createdAt.compareTo(b.createdAt));
          });

          if (!mounted) return;

          setState(() {
            loading = false;
            _todos = temp;
          });
        } else {
          if (!mounted) return;
         setState(() {
           loading = false;
           _todos = [];
         });
        }
      });
    } catch (error) {

      if (!mounted) return;

      setState(() {
        loading = false;
      });
      print(error);
    }
  }

  void createGroup(String groupName, String adminId) {
    if (!mounted) return;
    setState(() {
      showDialog(context: context, builder: (context){
        return Center(child: CircularProgressIndicator());
      });
    });
    DatabaseReference groupsRef = FirebaseDatabase.instance.ref().child('groups');
    String? groupId = groupsRef.push().key;

    groupsRef.child(groupId!).set({
      'groupName': groupName,
      'adminId': adminId,
      'token': token,
      'members': {
        adminId: true,
      },
    });
    print(groupId);
    if (!mounted) return;
    Navigator.pop(context);
  }

  Future<void> joinGroup(String groupId, String memberId) async {
    if (!mounted) return;
    showDialog(
      context: context,
      builder: (context) {
        return Center(child: CircularProgressIndicator());
      },
    );

    DatabaseReference userRef = FirebaseDatabase.instance.ref('users').child(memberId);
    DataSnapshot userSnapshot = await userRef.get();

    String memberName = '';

    if (userSnapshot.value != null && userSnapshot.value is Map) {
      Map<dynamic, dynamic> userData = userSnapshot.value as Map<dynamic, dynamic>;
      memberName = userData['username']?.toString() ?? '';
    } else {
    }

    DatabaseReference groupRef = FirebaseDatabase.instance.ref('groups').child(groupId);

    if (joinController.text == token) {
      await groupRef.child('members').update({
        memberName: true,
      });
      Navigator.pop(context);
    } else {
      Navigator.pop(context);
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            content: Text('Invalid Token'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text('Ok'),
              )
            ],
          );
        },
      );
    }
  }






  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[100],
      appBar: AppBar(
        backgroundColor: Colors.blueGrey[900],
        title: Text('Todo List'),
      actions: [
        IconButton(onPressed: (){
         showDialog(context: context, builder: (context){
           return Scaffold(
             backgroundColor: Colors.blueGrey[100],
             appBar: AppBar(
               backgroundColor: Colors.blueGrey[900],
               title: Text('Groups'),
             ),
             body: Center(
               child: SingleChildScrollView(
                 child: Padding(
                   padding: EdgeInsets.symmetric(horizontal: 96.0),
                   child: Column(
                     children: [
                       MaterialButton(
                         color: Colors.blueGrey[700],
                         onPressed: (){
                         showDialog(
                           context: context,
                           builder: (BuildContext context) {
                             return AlertDialog(
                               backgroundColor: Colors.blueGrey[800],
                               title: Text('Create Group',
                                 style: TextStyle(
                                     color: Colors.white
                                 ),),
                               content: TextField(
                                 cursorColor: Colors.white,
                                 style: TextStyle(
                                     color: Colors.white
                                 ),
                                 controller: groupController,
                                 decoration: InputDecoration(hintText: "Enter group name",
                                   hintStyle: TextStyle(
                                     color: Colors.grey[200],
                                   ),
                                   enabledBorder: OutlineInputBorder(
                                       borderRadius: BorderRadius.circular(12),
                                       borderSide: BorderSide(color: Colors.blueGrey)
                                   ),
                                   focusedBorder: OutlineInputBorder(
                                       borderRadius: BorderRadius.circular(12),
                                       borderSide: BorderSide(color: Colors.blueGrey)
                                   ),),
                               ),
                               actions:[
                                 TextButton(
                                   child: Text('CANCEL',
                                     style: TextStyle(
                                         color: Colors.white
                                     ),),
                                   onPressed: () {
                                     Navigator.pop(context);
                                     groupController.clear();
                                   },
                                 ),
                                 TextButton(
                                   child: Text('CREATE',
                                     style: TextStyle(
                                         color: Colors.white
                                     ),),
                                   onPressed: () {
                                     createGroup(groupController.text, FirebaseAuth.instance.currentUser!.uid);
                                     groupController.clear();
                                     Navigator.pop(context);
                                   },
                                 ),
                               ],
                             );
                           },
                         );
                       },
                       child: Center(
                         child: Text('Create Group',
                         style: TextStyle(color: Colors.white),),
                       ),),
                       SizedBox(height: 12,),
                       MaterialButton(
                         color: Colors.blueGrey[700],
                         onPressed: (){
                         showDialog(
                           context: context,
                           builder: (BuildContext context) {
                             return AlertDialog(
                               backgroundColor: Colors.blueGrey[800],
                               title: Text('Join Group',
                                 style: TextStyle(
                                     color: Colors.white
                                 ),),
                               content: TextField(
                                 cursorColor: Colors.white,
                                 style: TextStyle(
                                     color: Colors.white
                                 ),
                                 controller: joinController,
                                 decoration: InputDecoration(hintText: "Enter token",
                                   hintStyle: TextStyle(
                                     color: Colors.grey[200],
                                   ),
                                   enabledBorder: OutlineInputBorder(
                                       borderRadius: BorderRadius.circular(12),
                                       borderSide: BorderSide(color: Colors.blueGrey)
                                   ),
                                   focusedBorder: OutlineInputBorder(
                                       borderRadius: BorderRadius.circular(12),
                                       borderSide: BorderSide(color: Colors.blueGrey)
                                   ),),
                               ),
                               actions:[
                                 TextButton(
                                   child: Text('CANCEL',
                                     style: TextStyle(
                                         color: Colors.white
                                     ),),
                                   onPressed: () {
                                     Navigator.pop(context);
                                     joinController.clear();
                                   },
                                 ),
                                 TextButton(
                                   child: Text('JOIN',
                                     style: TextStyle(
                                         color: Colors.white
                                     ),),
                                   onPressed: () async {
                                    // String token = token;
                                     String groupId = existingGroupId;
                                     String memberId = FirebaseAuth.instance.currentUser!.uid;
                                     await joinGroup(groupId, memberId);
                                     joinController.clear();
                                     Navigator.pop(context);
                                   },

                                 ),
                               ],
                             );
                           },
                         );
                       },
                         child: Center(
                           child: Text('Join Group',
                           style: TextStyle(color: Colors.white),),
                         ),),
                     ],
                   ),
                 ),
               ),
             ),
           );
         });
    }, icon: Icon(Icons.group))
      ],),
      drawer: Drawer(
        backgroundColor: Colors.blueGrey[700],
        child: SingleChildScrollView(
          child: Column(
            children: [
          DrawerHeader(child: Center(child: Text('Todo Tasks',
            style: TextStyle(
                color: Colors.white
            ),))),
              ListTile(
                onTap: () {
                  showDialog(context: context, builder: (context){
                    return AlertDialog(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18)
                      ),
                      backgroundColor: Colors.blueGrey[900],
                      title: Text('Log Out',
                        style: TextStyle(
                            color: Colors.white
                        ),
                      ),
                      content: Text('Are you sure you want to log out?',
                        style: TextStyle(
                            fontSize: 20,
                            color: Colors.white
                        ),),
                      actions: [
                        TextButton(onPressed: (){
                          Navigator.pop(context);
                        }, child: Text('No',
                          style: TextStyle(
                              color: Colors.grey[300],
                              fontSize: 16
                          ),)),
                        TextButton(onPressed: (){
                          _auth.signOut();
                          Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)
                          => LoginScreen()), (route) => false);
                        }, child: Text('Yes',
                          style: TextStyle(
                              color: Colors.grey[300],
                              fontSize: 16
                          ),))
                      ],
                    );
                  });
                },
                leading: Icon(Icons.exit_to_app,
                color: Colors.white,),
                title: Text('Log Out',
                style: TextStyle(
                  color: Colors.white
                ),),
              )
            ],
          ),
        ),
      ),
      body: loading? Center(child: CircularProgressIndicator(
      )) : _todos.isEmpty? Center(
        child: Text('No Tasks'),
      ) : Padding(
        padding: EdgeInsets.fromLTRB(8, 12, 8, 8),
        child: ListView.builder(
          itemCount: _todos.length,
          itemBuilder: (BuildContext context, int index) {
            var todo = _todos[index];
            return Slidable(
              endActionPane: ActionPane(motion: StretchMotion(),
                  children: [
                    SlidableAction(
                      onPressed: (BuildContext context) {
                        _todoService.deleteTodo(
                          _auth.getCurrentUser().uid,
                          todo.taskId,
                        );
                        fetchTodos();
                      },
                      icon: Icons.delete,
                      backgroundColor: Colors.red.shade300,
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ]),
              child: GestureDetector(
                onLongPress: (){
                  showDialog(context: context, builder: (context){
                    return AlertDialog(
                        backgroundColor: Colors.transparent,
                        content: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(onPressed: () {
                              _todoService.deleteTodo(
                                _auth.getCurrentUser().uid,
                                todo.taskId,
                              );
                              fetchTodos();
                            }, icon:Icon(Icons.delete,
                              color: Colors.white,
                              size: 34,)),
                          ],
                        )
                    );
                  });
                },
                child: Container(
                  padding: EdgeInsets.all(4),
                  margin:   EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.blueGrey,
                    borderRadius: BorderRadius.circular(10)
                  ),
                  child: ListTile(
                    title: Padding(
                      padding: EdgeInsets.all(4),
                      child: Text(todo.task,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        decoration: todo.completed ? TextDecoration.lineThrough : TextDecoration.none,
                      ),),
                    ),
                    subtitle: Padding(
                      padding: EdgeInsets.only(left: 4.0),
                      child: Text(todo.createdAt,
                      style: TextStyle(
                        color: Colors.white
                      ),),
                    ),// Access task directly
                    trailing: Checkbox(
                      value: todo.completed,
                      onChanged: (bool? value) {
                        setState(() {
                          todo.completed = value ?? false;
                        });
                        _todoService.updateTodo(
                          _auth.getCurrentUser().uid,
                          todo.taskId,
                          value!,
                        );
                      },
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blueGrey[800],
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
          backgroundColor: Colors.blueGrey[800],
          title: Text('Add Task',
          style: TextStyle(
            color: Colors.white
          ),),
          content: TextField(
            cursorColor: Colors.white,
            style: TextStyle(
              color: Colors.white
            ),
            controller: _textFieldController,
            decoration: InputDecoration(hintText: "Enter task",
            hintStyle: TextStyle(
              color: Colors.grey[200],
            ),
              enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.blueGrey)
              ),
              focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.blueGrey)
              ),),
          ),
          actions:[
            TextButton(
              child: Text('CANCEL',
              style: TextStyle(
                color: Colors.white
              ),),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            TextButton(
              child: Text('ADD',
              style: TextStyle(
                color: Colors.white
              ),),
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
  bool completed;
  final String createdAt;

  Todo( {
    required this.taskId,
    required this.task,
    required this.completed,
    required this.createdAt,
  });
}






