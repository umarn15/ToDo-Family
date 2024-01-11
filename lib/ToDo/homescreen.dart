import 'dart:async';
import 'dart:collection';
import 'dart:ffi';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:untitled/Auth/AuthService.dart';
import 'package:untitled/Auth/Login.dart';
import 'package:untitled/ToDo/GroupMembers.dart';
import 'package:untitled/ToDo/ToDoService.dart';
import 'package:untitled/ToDo/Token.dart';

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
  final textFieldController = TextEditingController();
  
  String token = generateToken();
  List<String> GroupIds = [];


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
      showDialog(
        context: context,
        builder: (context) {
          return Center(child: CircularProgressIndicator());
        },
      );
    });

    DatabaseReference groupsRef = FirebaseDatabase.instance.ref().child('groups');
    String? groupId = groupsRef.push().key;

    Map<String, dynamic> members = {
      adminId: true,
    };

    groupsRef.child(groupId!).set({
      'groupName': groupName,
      'token': token,
      'admins': {
        adminId: true,
      },
      'members': members,
    });
    GroupIds.add(groupId);
    print('Group IDs: $GroupIds');
    print('Generated token: $token');
    print(groupId);
    if (!mounted) return;
    Navigator.pop(context);
  }

  Future joinGroup(String groupId, String memberId, String enteredToken) async {
    DatabaseReference groupRef = FirebaseDatabase.instance.ref('groups').child(groupId);
    DataSnapshot snapshot = await groupRef.child('token').get();
    String groupToken = snapshot.value.toString();

    if (enteredToken == groupToken) {
      await groupRef.child('members').update({
        memberId: true,
      });
     // return;
    } else {
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.blueGrey[900],
        title: Text('Todo List'),
      actions: [
        
        // group list and members list screen
        
        IconButton(
          onPressed: () async {
            Map<String, String> groupNames = {};
            try {
              DataSnapshot snapshot = await groupsRef.get();
              Map<dynamic, dynamic>? groupsData = snapshot.value as Map<dynamic, dynamic>?;

              if (groupsData != null) {
                groupsData.forEach((key, value) {
                  groupNames[key.toString()] = value['groupName'].toString();
                });
              }
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)
                    ),
                    backgroundColor: Colors.blueGrey[800],
                    title: Text('Your Groups:',
                        style: TextStyle(
                            color: Colors.white
                        )),
                    content: SingleChildScrollView(
                      child: Column(
                        children: groupNames.entries.map((entry) {
                          return GestureDetector(
                            onTap: (){
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => GroupMembersScreen(entry.key),
                                ),
                              );
                            },
                            child: Container(
                              margin: EdgeInsets.all(4),
                              padding: EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.blueGrey[900],
                                borderRadius: BorderRadius.circular(8)
                              ),
                              child: Center(
                                child: Text(
                                  entry.value,
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  );
                },
              );
            } catch (error) {
              print('Error fetching groups: $error');
            }
          },
          icon: Icon(Icons.group),
        ),
       
       // create/join groups screen
        
        IconButton(onPressed: () async {
         showDialog(context: context, builder: (context){
           return Scaffold(
             backgroundColor: Colors.black,
             appBar: AppBar(
               backgroundColor: Colors.blueGrey[900],
               title: Text('Join Groups'),
             ),
             body: Center(
               child: SingleChildScrollView(
                 child: Padding(
                   padding: EdgeInsets.symmetric(horizontal: 96.0),
                   child: Column(
                     children: [
                       MaterialButton(
                         shape: RoundedRectangleBorder(
                           borderRadius: BorderRadius.circular(6)
                         ),
                         color: Colors.blueGrey[800],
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
                         child: Padding(
                           padding: EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                           child: Text('Create Group',
                           style: TextStyle(color: Colors.white),),
                         ),
                       ),),
                       SizedBox(height: 14,),
                       MaterialButton(
                         shape: RoundedRectangleBorder(
                           borderRadius: BorderRadius.circular(6)
                         ),
                         color: Colors.blueGrey[800],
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
                                   decoration: InputDecoration(hintText: "Enter code",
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
                                     child: Text(
                                       'JOIN',
                                       style: TextStyle(
                                         color: Colors.white,
                                       ),
                                     ),
                                     onPressed: () async {
                                       DataSnapshot snapshot = await groupsRef.get();
                                       Map<dynamic, dynamic>? groupsData = snapshot.value as Map<dynamic, dynamic>?;

                                       if (groupsData != null) {
                                         groupsData.forEach((key, value) async {
                                           String token = value['token'];
                                           if (token == joinController.text) {
                                             String groupId = key.toString();
                                             String memberId = FirebaseAuth.instance.currentUser!.uid;

                                             await joinGroup(groupId, memberId, joinController.text);
                                             Navigator.pop(context);
                                               joinController.clear(); }
                                              else {
                                             }
                                           }
                                      );
                                       }
                                     },

                                   ),
                                 ],
                               );
                             },
                           );
                         },
                         child: Padding(
                           padding: EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                           child: Center(
                             child: Text('Join Group',
                               style: TextStyle(color: Colors.white),),
                           ),
                         ),),
                     ],
                   ),
                 ),
               ),
             ),
           );
         });
    }, icon: Icon(Icons.group_add))
      ],),
      drawer: Drawer(
        backgroundColor: Colors.blueGrey[700],
        child: SingleChildScrollView(
          child: Column(
            children: [
          DrawerHeader(child: Center(child: Text('Todo Family',
            style: TextStyle(
                color: Colors.white,
                fontSize: 20
            ),))),
              
              // log out function
              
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
                            color: Colors.white,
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
                color: Colors.white,
                size: 25,),
                title: Text('Log Out',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18
                ),),
              )
            ],
          ),
        ),
      ),
      
      // displaying tasks in homescreen
      
      body: loading? Center(child: CircularProgressIndicator(
      )) : _todos.isEmpty? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
       //   crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset('lib/Assets/idea.png',
              height: 100,
              width: 100,),
            SizedBox(height: 12),
            Text('No Tasks',
            style: TextStyle(
              color: Colors.white
            ),),
          ],
        ),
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
                    color: Colors.blueGrey[700],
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
  
  // adding tasks function
  
  _addTodoDialog(BuildContext context) {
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
            controller: textFieldController,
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
                if(textFieldController.text.isNotEmpty){
                _todoService.addTodo(_auth.getCurrentUser().uid,
                    textFieldController.text.trim());
                fetchTodos();
                Navigator.pop(context);
                textFieldController.clear();
              } },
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






