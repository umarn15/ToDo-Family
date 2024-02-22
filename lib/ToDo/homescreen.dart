import 'dart:async';
import 'dart:collection';
import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/services.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:intl/intl.dart';
import 'package:untitled/Auth/AuthService.dart';
import 'package:untitled/Auth/Login.dart';
import 'package:untitled/Description.dart';
import 'package:untitled/ToDo/GroupMembers.dart';
import 'package:untitled/ToDo/ToDoService.dart';
import 'package:untitled/ToDo/Token.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:untitled/ToDo/editTask.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key,});
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AuthService _auth = AuthService();
  final TodoService _todoService = TodoService();
  List<Todo> _todos = [];
  final DatabaseReference _database = FirebaseDatabase.instance.ref('Todos');
  final DatabaseReference usersRef = FirebaseDatabase.instance.ref('users');
  final DatabaseReference groupsRef = FirebaseDatabase.instance.ref('groups');
  final groupController = TextEditingController();
  final joinController = TextEditingController();
  final textFieldController = TextEditingController();
  final TextEditingController _searchController = TextEditingController();

  StreamSubscription<DatabaseEvent>? subscription;
  StreamSubscription<DatabaseEvent>? groupSubscription;
  StreamSubscription<DatabaseEvent>? todoSubscription;

  String token = generateToken();
  String _searchQuery = '';
  List<String> GroupIds = [];
  String selectedMemberId = '';
  String selectedMemberName = '';
  String selectedGroupId = '';
  List<String> memberIds = [];
  bool loading = false;
  String GroupId = '';
  Map<String, bool> isMemberVisible = {};
  Map<String, bool> isGroupVisibleMap = {};
  String selectedGroupName = '';
  String Groupname = '';
  bool selected = false;
  String MemberName = '';
  bool NotAdmin = true;
  bool firstTime = false;
  bool admin = false;
  bool noData = false;
  bool searchField = false;

  final imagePicker= myImagePicker();
  File? pickedImage;
  profileImage? userData;

  @override
  void initState() {
    super.initState();
    fetchGroupDetails();
    fetchTodos();
    fetchUserName();
    getImages();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    subscription!.cancel();
    groupSubscription!.cancel();
    todoSubscription!.cancel();
    _searchController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey[900],
        appBar: AppBar(
          backgroundColor: Colors.cyan[900],
          title: searchField == false? Text('To Do List') :
          TextField(
            autofocus: true,
            cursorColor: Colors.white,
            controller: _searchController,
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: 'Search Tasks',
              hintStyle: TextStyle(color: Colors.grey[300]),
            ),
            style: TextStyle(color: Colors.white),
          ),

          actions: [

            IconButton(onPressed: (){
             if(searchField == false) {
               setState(() {
                searchField = true;
              });
             } else {
               setState(() {
                 searchField = false;
                 _searchController.clear();
               });
             }
            }, icon: Icon(searchField == false? Icons.search : Icons.close)),

            // group list and members list screen

            IconButton(
              onPressed: () async {
                await  _showGroupDialog();  },
              icon: Icon(Icons.group),),


            // create/join groups screen

            IconButton(onPressed: () async {
              showDialog(context: context, builder: (context) {
                return SafeArea(
                  child: Scaffold(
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
                                onPressed: () {
                                  showDialog(
                                    barrierDismissible: false,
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
                                          decoration: InputDecoration(
                                            hintText: "Enter group name",
                                            hintStyle: TextStyle(
                                              color: Colors.grey[200],
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                                borderRadius: BorderRadius.circular(
                                                    12),
                                                borderSide: BorderSide(
                                                    color: Colors.blueGrey.shade600)
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                                borderRadius: BorderRadius.circular(
                                                    12),
                                                borderSide: BorderSide(
                                                    color: Colors.blueGrey.shade600)
                                            ),),
                                        ),
                                        actions: [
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
                                              onPressed: () async {
                                                // bool groupExists = await CheckIfGroupExists(groupController.text);
                                                // if (groupExists && groupController.text.isNotEmpty) {
                                                //   showDialog(
                                                //     context: context,
                                                //     builder: (BuildContext context) {
                                                //       return AlertDialog(
                                                //         backgroundColor: Colors.blueGrey[800],
                                                //         title: Text(
                                                //           'Error',
                                                //           style: TextStyle(color: Colors.white),
                                                //         ),
                                                //         content: Text(
                                                //           'Group name already exists. Please choose a different name.',
                                                //           style: TextStyle(color: Colors.white),
                                                //         ),
                                                //         actions: [
                                                //           TextButton(
                                                //             child: Text(
                                                //               'OK',
                                                //               style: TextStyle(color: Colors.white),
                                                //             ),
                                                //             onPressed: () {
                                                //               Navigator.pop(context);
                                                //             },
                                                //           ),
                                                //         ],
                                                //       );
                                                //     },
                                                //   );
                                                // }
                                                // else
                                                if(groupController.text.isNotEmpty){
                                                  setState(() {
                                                    createGroup(groupController.text,
                                                        FirebaseAuth.instance.currentUser!.uid);
                                                    fetchGroupDetails();
                                                    noData = false;
                                                    groupController.clear();
                                                  });
                                                  Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=>
                                                      HomeScreen()), (route) => false);
                                                  ScaffoldMessenger.of(context).showSnackBar(
                                                    SnackBar(
                                                      content: Text('Group created'),
                                                      duration: Duration(seconds: 2),
                                                    ),
                                                  );
                                                }
                                                else if(groupController.text.isEmpty){
                                                  Navigator.pop(context);
                                                  ScaffoldMessenger.of(context).showSnackBar(
                                                    SnackBar(
                                                      content: Text('Group name can\'t be empty'),
                                                      duration: Duration(seconds: 2),
                                                    ),
                                                  );
                                                }
                                              }
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                },
                                child: Center(
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 12),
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
                                onPressed: () {
                                  showDialog(
                                    barrierDismissible: false,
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
                                          decoration: InputDecoration(
                                            hintText: "Enter code",
                                            hintStyle: TextStyle(
                                              color: Colors.grey[200],
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                                borderRadius: BorderRadius.circular(
                                                    12),
                                                borderSide: BorderSide(
                                                    color: Colors.blueGrey)
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                                borderRadius: BorderRadius.circular(
                                                    12),
                                                borderSide: BorderSide(
                                                    color: Colors.blueGrey)
                                            ),),
                                        ),
                                        actions: [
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

                                              if (groupsData != null && joinController.text.isNotEmpty) {
                                                bool tokenFound = false;

                                                groupsData.forEach((key, value) async {
                                                  String token = value['token'];
                                                  if (token == joinController.text) {
                                                    setState(() {
                                                      tokenFound = true;
                                                      String groupId = key.toString();
                                                      String memberId = FirebaseAuth.instance.currentUser!.uid;
                                                      joinGroup(groupId, memberId, joinController.text);
                                                      fetchGroupDetails();
                                                      //     fetchTodos();
                                                      noData = false;
                                                      joinController.clear();
                                                    });
                                                    Navigator.pop(context);

                                                    ScaffoldMessenger.of(context).showSnackBar(
                                                      SnackBar(
                                                        content: Text('Successfully joined group'),
                                                        duration: Duration(seconds: 2),
                                                      ),
                                                    );
                                                  }
                                                });
                                                if (!tokenFound) {
                                                  Navigator.pop(context);
                                                  ScaffoldMessenger.of(context).showSnackBar(
                                                    SnackBar(
                                                      content: Text('Error joining group: Invalid token'),
                                                      duration: Duration(seconds: 2),
                                                    ),
                                                  );
                                                  joinController.clear();
                                                }
                                              }
                                            },
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                },
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 12),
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
                  ),
                );
              });
            }, icon: Icon(Icons.group_add))
          ],),
        drawer: Drawer(
          backgroundColor: Colors.cyan[900],
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DrawerHeader(
                  child: Center(
                    child: Column(
                      children: [
                        GestureDetector(
                          onTap: () {
                            userData!.imageLink != null ? showDialog(
                              context: context,
                              builder: (context) {
                                return SafeArea(
                                  child: Material(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Colors.black87,
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                          vertical: MediaQuery.of(context).size.height * 0.02,
                                        ),
                                        child: SingleChildScrollView(
                                          physics: NeverScrollableScrollPhysics(),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  IconButton(
                                                    onPressed: () {
                                                      setState(() {
                                                        Navigator.pop(context);
                                                      });
                                                    },
                                                    icon: Icon(
                                                      Icons.arrow_back_ios_new,
                                                      color: Colors.grey[200],
                                                    ),
                                                  ),
                                                  SizedBox(width: MediaQuery.of(context).size.width * 0.04),
                                                  Text(
                                                    'Profile photo',
                                                    style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: MediaQuery.of(context).size.height * 0.025,
                                                    ),
                                                  ),
                                                  SizedBox(width: MediaQuery.of(context).size.width * 0.4),
                                                  GestureDetector(
                                                    onTap: () async {
                                                      final file = await imagePicker.pickNewImage();
                                                      if (file != null) {
                                                        setState(() {
                                                          pickedImage = file;
                                                          uploadImage(pickedImage);
                                                        });
                                                        Navigator.pop(context);
                                                      }
                                                    },
                                                    child: Icon(
                                                      Icons.edit,
                                                      size: MediaQuery.of(context).size.height * 0.03,
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Padding(
                                                padding: EdgeInsets.symmetric(
                                                  vertical: MediaQuery.of(context).size.height * 0.15,
                                                  horizontal: MediaQuery.of(context).size.width * 0.02,
                                                ),
                                                child: userData!.imageLink != null
                                                    ? ClipRRect(
                                                  borderRadius: BorderRadius.circular(6),
                                                  child: CachedNetworkImage(
                                                    imageUrl: userData!.imageLink,
                                                    placeholder: (context, url) =>
                                                        CircularProgressIndicator(
                                                          color: Colors.white,
                                                        ),
                                                  ),
                                                )
                                                    : Icon(
                                                  Icons.person,
                                                  size: MediaQuery.of(context).size.height * 0.12,
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ) : null;
                          },
                          child: Stack(
                            alignment: AlignmentDirectional.bottomEnd,
                            children: [
                              Container(
                                clipBehavior: Clip.antiAliasWithSaveLayer,
                                height: MediaQuery.of(context).size.height * 0.11,
                                width: MediaQuery.of(context).size.height * 0.11,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.blueGrey,
                                ),
                                child: userData != null ? CachedNetworkImage(
                                  imageUrl: userData!.imageLink,
                                  placeholder: (context, url) => CircularProgressIndicator(
                                    color: Colors.blueGrey[900],
                                  ),
                                ) : Icon(
                                  Icons.person,
                                  size: MediaQuery.of(context).size.height * 0.09,
                                ),
                              ),
                              GestureDetector(
                                onTap: () async {
                                  final file = await imagePicker.pickNewImage();
                                  if (file != null) {
                                    setState(() {
                                      pickedImage = file;
                                      uploadImage(pickedImage);
                                    });
                                  }
                                },
                                child: Container(
                                  height: MediaQuery.of(context).size.height * 0.028,
                                  width: MediaQuery.of(context).size.height * 0.028,
                                  decoration: BoxDecoration(
                                    color: Colors.blueGrey[100],
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.edit,
                                    size: MediaQuery.of(context).size.height * 0.017,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(top: MediaQuery.of(context).size.height * 0.008),
                          child: Wrap(
                            children: [
                              Text(
                                MemberName != null ? MemberName : 'ToDo Family',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: MediaQuery.of(context).size.height * 0.024,
                                ),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                // log out function
                ListTile(
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => HowToUse()));
                  },
                  leading: Icon(
                    Icons.question_mark,
                    color: Colors.white,
                    size: MediaQuery.of(context).size.height * 0.027,
                  ),
                  title: Text(
                    'How to Use',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: MediaQuery.of(context).size.height * 0.020,
                    ),
                  ),
                ),
                ListTile(
                  onTap: () {
                    showDialog(context: context, builder: (context) {
                      return AlertDialog(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                        backgroundColor: Colors.blueGrey[900],
                        title: Text(
                          'Log Out',
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        ),
                        content: Text(
                          'Are you sure you want to log out?',
                          style: TextStyle(
                            fontSize: MediaQuery.of(context).size.height * 0.022,
                            color: Colors.white,
                          ),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: Text(
                              'No',
                              style: TextStyle(
                                color: Colors.grey[300],
                                fontSize: MediaQuery.of(context).size.height * 0.020,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              _auth.signOut();
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(builder: (context) => LoginScreen()),
                                    (route) => false,
                              );
                            },
                            child: Text(
                              'Yes',
                              style: TextStyle(
                                color: Colors.grey[300],
                                fontSize: MediaQuery.of(context).size.height * 0.020,
                              ),
                            ),
                          ),
                        ],
                      );
                    });
                  },
                  leading: Icon(
                    Icons.logout,
                    color: Colors.white,
                    size: MediaQuery.of(context).size.height * 0.027,
                  ),
                  title: Text(
                    'Log Out',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: MediaQuery.of(context).size.height * 0.020,
                    ),
                  ),
                ),
                ListTile(
                  onTap: () {
                    SystemNavigator.pop();
                  },
                  leading: Icon(
                    Icons.exit_to_app_rounded,
                    color: Colors.white,
                    size: MediaQuery.of(context).size.height * 0.027,
                  ),
                  title: Text(
                    'Exit App',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: MediaQuery.of(context).size.height * 0.020, ),
                  ),
                )
              ],
            ),
          ),
        ),
        body: loading ? Center(child: CircularProgressIndicator(color: Colors.white,)) : _todos.isEmpty?
        Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'lib/Assets/idea.png',
                height: MediaQuery.of(context).size.width * 0.2,
                width: MediaQuery.of(context).size.width * 0.2,
              ),
              SizedBox(height: MediaQuery.of(context).size.height * 0.02),
              Text(
                'No Tasks',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: MediaQuery.of(context).size.width * 0.04,
                ),
              ),
            ],
          ),
        ) : Padding(
          padding: EdgeInsets.fromLTRB(
            MediaQuery.of(context).size.width * 0.01,
            MediaQuery.of(context).size.height * 0.02,
            MediaQuery.of(context).size.width * 0.01,
            MediaQuery.of(context).size.height * 0.01,
          ),
          child: ListView.builder(
            itemCount: _filterTodos().length,
            itemBuilder: (BuildContext context, int index) {
              var todo = _filterTodos()[index];
              String assignedmembername = todo.assignedMemberName;
              return Slidable(
                endActionPane: ActionPane(
                  motion: StretchMotion(),
                  children: [
                    SlidableAction(
                      onPressed: (BuildContext context) async {
                        String taskId = todo.taskId;
                        DataSnapshot taskSnapshot = await _database.child('Todos/todos/$taskId/groupId').get();
                        String groupId = taskSnapshot.value.toString();
                        if(await isAdmin(todo.groupId)) {
                          _todoService.deleteTodo(
                            _auth.getCurrentUser().uid,
                            todo.taskId,
                          );
                        } else {
                          print(taskId);
                          print(groupId);
                          notAllowed();
                        }
                      },
                      icon: Icons.delete,
                      backgroundColor: Colors.red.shade300,
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ],
                ),
                child: GestureDetector(
                  onLongPress: () async {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          backgroundColor: Colors.transparent,
                          content: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              IconButton(
                                onPressed: () async {
                                  String taskId = todo.taskId;
                                  DataSnapshot taskSnapshot = await _database.child('Todos/todos/$taskId/groupId').get();
                                  String groupId = taskSnapshot.value.toString();
                                  if(await isAdmin(todo.groupId))
                                  {
                                    _todoService.deleteTodo(
                                      _auth.getCurrentUser().uid,
                                      todo.taskId,
                                    );
                                    Navigator.pop(context);
                                  }
                                  else {
                                    notAllowed();
                                  }
                                },
                                icon: Icon(
                                  Icons.delete,
                                  color: Colors.white,
                                  size: MediaQuery.of(context).size.width * 0.08,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) => editTask(
                        task: todo.task,
                        taskId: todo.taskId,
                        groupId: todo.groupId, memberName: todo.assignedMemberName,
                          assignedAt:  DateFormat('MMM d, HH:mm').format(DateTime.fromMillisecondsSinceEpoch(todo.createdAt)),
                      ),
                    ));
                  },
                  child: Container(
                    padding: EdgeInsets.all(MediaQuery.of(context).size.width * 0.01),
                    margin: EdgeInsets.all(MediaQuery.of(context).size.width * 0.007),
                    decoration: BoxDecoration(
                        color: Colors.blueGrey[700],
                        borderRadius: BorderRadius.circular(12)
                    ),
                    child: ListTile(
                      title: Wrap(
                        children: [
                          Text(
                            todo.task.length < 48 ? todo.task : '${todo.task.substring(0, 48)}...',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: MediaQuery.of(context).size.width * 0.046,
                              fontWeight: FontWeight.bold,
                              decoration: todo.completed ? TextDecoration.lineThrough : TextDecoration.none,
                            ),
                          ),
                        ],
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 6, bottom: 6),
                            child: Padding(
                              padding: EdgeInsets.only(left: 4.0),
                              child: Text(
                                DateFormat.MMMEd().format(DateTime.fromMillisecondsSinceEpoch(todo.createdAt)),
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                          Wrap(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.blueGrey[900],
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(8.0),
                                  child: Text(
                                    FirebaseAuth.instance.currentUser!.uid == todo.assignedUserId
                                        ? '$assignedmembername (You)'
                                        : todo.assignedMemberName,
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.only(top: 8, left: 8),
                                child: Text(
                                  'Group:  ' + todo.groupName,
                                  style: TextStyle(
                                    color: Colors.blueGrey[100],
                                    fontWeight: FontWeight.bold,
                                    fontSize: MediaQuery.of(context).size.width * 0.035,
                                  ),
                                ),
                              )
                            ],
                          ),
                        ],
                      ),
                      trailing: Theme(
                        data: this.mounted ? Theme.of(context).copyWith(
                          unselectedWidgetColor: Colors.grey[300],
                        ) : null!,
                        child: Checkbox(
                          value: todo.completed,
                          onChanged: (bool? value) {
                            String currentUserId = _auth.getCurrentUser().uid;
                            if (currentUserId == todo.assignedUserId) {
                              todo.completed = value ?? false;
                              _todoService.updateTodo(
                                _auth.getCurrentUser().uid,
                                todo.taskId,
                                value!,
                              );
                            } else {
                              notAllowed();
                            }
                          },
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.cyan[800],
          onPressed: () async {
            _addTodoDialog(context);
          },
          child: Icon(Icons.add),
        ),
      ),
    );
  }

  // Functions




  Future<void> fetchTodos() async {
    if (!mounted) return;
    setState(() {
      loading = true;
    });

    try {
      DatabaseReference reference = _database.child('todos');

      todoSubscription = reference.onValue.listen((event) async {
        if (event.snapshot.value != null) {
          Map<dynamic, dynamic> todosMap = event.snapshot.value as LinkedHashMap;
          List<Todo> temp = [];

          for (var entry in groupDetails.entries) {
            bool isMember = await isUserMember(entry.key);
            if (isMember) {
              todosMap.forEach((key, value) {
                if (value['groupId'] == entry.key) {
                  Todo todo = Todo(
                      taskId: key,
                      task: value['task'],
                      completed: value['completed'],
                      assignedUserId: value['assignedUserId'],
                      createdAt: value['created_at'],
                      assignedMemberName: value['assignedMemberName'],
                      groupId: value['groupId'],
                      groupName: value['groupName']
                  );
                  temp.add(todo);
                }
              });
            }
          }

          temp.sort((a, b) => b.createdAt.compareTo(a.createdAt));
          if (!mounted) return;
          setState(() {
            _todos = temp;
            loading = false;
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
      setState(() {
        loading = false;
      });
      print(error);
    }
  }


  Future<void> createGroup(String groupName, String adminId) async {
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
    String groupId = groupsRef.push().key!;

    Map<String, dynamic> members = {
      adminId: true,
    };

    await groupsRef.child(groupId!).set({
      'groupName': groupName,
      'token': token,
      'admins': {
        adminId: true,
      },
      'members': members,
    });

    if (!mounted) return;
    setState(() {
      GroupIds.add(groupId);
    });

    // if (!mounted) return;
    // Navigator.pop(context);
  }


  Future joinGroup(String groupId, String memberId, String enteredToken) async {
    DatabaseReference groupRef = FirebaseDatabase.instance.ref('groups').child(groupId);
    DataSnapshot snapshot = await groupRef.child('token').get();
    String groupToken = snapshot.value.toString();

    if (enteredToken == groupToken) {
      await groupRef.child('members').update({
        memberId: true,
      });
    } else {
      return;
    }
  }


  Map<String, String> groupDetails = {};
  Future<void> fetchGroupDetails() async {
    try {
      groupSubscription = groupsRef.onValue.listen((event) {
        if (event.snapshot.exists) {
          Map<dynamic, dynamic>? groupsData = event.snapshot.value as Map<dynamic, dynamic>?;

          if (groupsData != null) {
            groupDetails.clear();
            groupsData.forEach((key, value) {
              groupDetails[key.toString()] = value['groupName'].toString();
              GroupId = key.toString();
              isUsermember(GroupId);
            });
          }
        } else {

        }
      });
    } catch (error) {
      print('Error fetching groups: $error');
    }
  }

  Future<bool> isUsermember(String groupId) async {
    try {
      String currentUserId = _auth.getCurrentUser().uid;
      DatabaseReference groupRef = groupsRef.child(groupId);
      DataSnapshot groupSnapshot = await groupRef.get();

      Map<Object?, Object?> groupData = groupSnapshot.value as Map<Object?, Object?>;
      if (groupData != null && groupData['members'] != null) {
        Map<Object?, Object?> adminsMap = groupData['members'] as Map<Object?, Object?>;
        bool isMember = adminsMap[currentUserId] as bool? ?? false;
        if (isMember) {
          fetchTodos();
        }
        return isMember;
      } else {
        return false;
      }
    } catch (error) {
      print('Error checking user status: $error');
      return false;
    }
  }

  void _onSearchChanged() {
    setState(() {
      _searchQuery = _searchController.text;
    });
  }

  List<Todo> _filterTodos() {
    if (_searchQuery.isEmpty) {
      return _todos;
    } else {
      return _todos.where((todo) => todo.task.toLowerCase().contains(_searchQuery.toLowerCase())).toList();
    }
  }

  // Future<bool> _isAssignedUser(String assignedUserId) async {
  //   String currentUserId = _auth.getCurrentUser().uid;

  //   if (currentUserId == assignedUserId) {
  //     return true;
  //  }  else {
  //    return false;
  //  }
  // }


  Future<bool> isAdmin(String groupid) async {
    try {
      String currentUserId = _auth.getCurrentUser().uid;
      DatabaseReference groupRef = groupsRef.child(groupid);
      DataSnapshot groupSnapshot = await groupRef.get();

      Map<Object?, Object?> groupData = groupSnapshot.value as Map<Object?, Object?>;

      if (groupData != null && groupData['admins'] != null) {
        Map<Object?, Object?> adminsMap = groupData['admins'] as Map<Object?, Object?>;
        return adminsMap[currentUserId] as bool? ?? false;
      } else {
        return false;
      }
    } catch (error) {
      print('Error checking admin status: $error');
      return false;
    }
  }

  Future<bool> isUserMember(String groupId) async {
    try{
      String currentUserId = _auth.getCurrentUser().uid;
      DatabaseReference groupRef = groupsRef.child(groupId);
      DataSnapshot groupSnapshot = await groupRef.get();

      Map<Object?, Object?> groupData = groupSnapshot.value as Map<Object?, Object?>;
      if (groupData != null && groupData['members'] != null) {
        Map<Object?, Object?> adminsMap = groupData['members'] as Map<Object?, Object?>;
        return adminsMap[currentUserId] as bool? ?? false;
      } else {
        return false;
      }
    } catch (error){
      print('Error checking user status: $error');
      return false;
    }
  }


  Future<Member> fetchMember(String memberId) async {
    DataSnapshot snapshot = await FirebaseDatabase.instance.ref().child('users')
        .child(memberId).child('username').get();
    return Member.fromSnapshot(snapshot);
  }


  Future<List<String>> _fetchMembersForGroup(String groupName) async {
    try {
      DataSnapshot snapshot = await groupsRef.orderByChild('groupName').equalTo(groupName).get();
      Map<dynamic, dynamic>? groupData = snapshot.value as Map<dynamic, dynamic>?;

      if (groupData != null) {
        Map<dynamic, dynamic>? membersMap = groupData.values.first['members'] as Map<dynamic, dynamic>?;

        if (membersMap != null) {
          memberIds = membersMap.keys.cast<String>().toList();

          List<String> memberNames = [];

          for (String memberId in memberIds) {
            DataSnapshot memberSnapshot = await usersRef.child(memberId).child('username').get();
            String memberName = memberSnapshot.value.toString();
            memberNames.add(memberName);
          }

          return memberNames;
        }
      }
    } catch (error) {
      print('Error fetching members for group $groupName: $error');
    }

    return [];
  }


  Future<void> _addTodoDialog(BuildContext context) async {
    // bool isAdminUser = await isAdmin(GroupId);
    Map<String, String> groupData = {};
    Map<String, String> userGroupData = {};

    try {
      DataSnapshot snapshot = await groupsRef.get();
      Map<dynamic, dynamic>? groupsData = snapshot.value as Map<dynamic, dynamic>?;

      if (groupsData != null) {
        await Future.forEach(groupsData.entries, (entry) async {
          String groupId = entry.key.toString();
          String groupName = entry.value['groupName'].toString();

          bool isMember = await isUsermember(groupId);
          if (isMember) {
            userGroupData[groupId] = groupName;
            noData = true;
          } else {
            noData = false;
          }
        });
      }
    } catch (error) {
      print('Error fetching group data: $error');
    }

    showDialog(
      context: context,
      builder: (BuildContext context) {
        bool isGroupVisible = false;
        return SafeArea(
          child: StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              return Scaffold(
                backgroundColor: Colors.black,
                appBar: AppBar(
                  backgroundColor: Colors.blueGrey[900],
                  title: Text('Add Task'),
                ),
                body: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.fromLTRB(18, 26, 18, 2),
                        child: TextField(
                          maxLength: 25000,
                          maxLines: null,
                          cursorColor: Colors.white,
                          style: TextStyle(color: Colors.white),
                          controller: textFieldController,
                          decoration: InputDecoration(
                            hintText: "Enter task",
                            hintStyle: TextStyle(color: Colors.grey[200]),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: Colors.blueGrey),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: Colors.blueGrey),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * (noData ? 0.33 : 0.14)),
                        child: Text(
                          noData
                              ? 'Select member:'
                              : !noData
                              ? 'Create a group to select member.'
                              : '',
                          style: TextStyle(color: Colors.white, fontSize: MediaQuery.of(context).size.width * 0.04),
                        ),
                      ),
                      SizedBox(height: MediaQuery.of(context).size.width * 0.02),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: userGroupData.entries.map((entry) {
                          String groupId = entry.key;
                          String groupName = entry.value;
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Wrap(
                                children: [
                                  Padding(
                                    padding: EdgeInsets.fromLTRB(
                                        MediaQuery.of(context).size.width * 0.05,
                                        MediaQuery.of(context).size.width * 0.03,
                                        MediaQuery.of(context).size.width * 0.17,
                                        MediaQuery.of(context).size.width * 0.03),
                                    child: Text(
                                      groupName,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: MediaQuery.of(context).size.width * 0.044,
                                      ),
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () async {
                                      setState(() {
                                        selectedGroupName = groupName;
                                        selectedGroupId = groupId;
                                        GroupId = selectedGroupId;
                                        isGroupVisible = !isGroupVisible;
                                        selected = false;
                                      });
                                      bool ISAdminUser = await isAdmin(GroupId);
                                      if (ISAdminUser) setState(() => admin = true);
                                      print(selectedGroupId);
                                    },
                                    icon: Icon(
                                      isGroupVisible && selectedGroupName == groupName
                                          ? Icons.arrow_drop_up
                                          : Icons.arrow_drop_down,
                                      color: Colors.white,
                                      size: MediaQuery.of(context).size.width * 0.06,
                                    ),
                                  ),
                                ],
                              ),
                              if (isGroupVisible && selectedGroupId == groupId) ...[
                                FutureBuilder<List<String>>(
                                  future: _fetchMembersForGroup(selectedGroupName),
                                  builder: (context, snapshot) {
                                    if (snapshot.connectionState == ConnectionState.waiting &&
                                        !firstTime) {
                                      return Center(
                                        child: CircularProgressIndicator(
                                          color: Colors.white,
                                          strokeAlign: BorderSide.strokeAlignInside,
                                          strokeWidth: 3,
                                        ),
                                      );
                                    } else if (snapshot.hasData) {
                                      List<String> memberNames = snapshot.data!;
                                      return ListView.builder(
                                        shrinkWrap: true,
                                        physics: NeverScrollableScrollPhysics(),
                                        itemCount: memberNames.length,
                                        itemBuilder: (BuildContext context, index) {
                                          bool isCurrentUser =
                                              FirebaseAuth.instance.currentUser!.uid ==
                                                  memberIds[index];
                                          String MemberName = memberNames[index];
                                          return buildMemberTile(
                                            selectedMemberName == memberNames[index] && selected,
                                            isCurrentUser && admin
                                                ? '$MemberName (You) (Admin)'
                                                : isCurrentUser
                                                ? '$MemberName (You)'
                                                : MemberName,
                                            memberIds[index],
                                                () async {
                                              bool isAdminUser = await isAdmin(GroupId);
                                              if (isAdminUser) {
                                                setState(() {
                                                  selectedMemberId = memberIds[index];
                                                  selectedMemberName = memberNames[index];
                                                  selected = true;
                                                  firstTime = true;
                                                  NotAdmin = false;
                                                });
                                              } else {
                                                notAdmin();
                                              }
                                            },
                                                () {
                                              setState(() {
                                                selectedMemberId = '';
                                                selectedMemberName = '';
                                                selected = false;
                                              });
                                            },
                                          );
                                        },
                                      );
                                    } else if (firstTime) {
                                      return Center(
                                        child: CircularProgressIndicator(
                                          color: Colors.white,
                                          strokeAlign: BorderSide.strokeAlignInside,
                                          strokeWidth: 3,
                                        ),
                                      );
                                    } else if (!firstTime) {
                                      return Padding(
                                        padding: EdgeInsets.all(18.0),
                                        child: Text(
                                          'Error fetching member names.',
                                          style: TextStyle(color: Colors.white),
                                        ),
                                      );
                                    } else {
                                      return SizedBox();
                                    }
                                  },
                                ),
                              ]
                            ],
                          );
                        }).toList(),
                      ),
                      Padding(
                        padding: EdgeInsets.only(top: MediaQuery.of(context).size.width * 0.03),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            MaterialButton(
                              color: Colors.blueGrey[900],
                              child: Text('CANCEL', style: TextStyle(color: Colors.white)),
                              onPressed: () {
                                Navigator.pop(context);
                              },
                            ),
                            SizedBox(width: MediaQuery.of(context).size.width * 0.07),
                            MaterialButton(
                              color: Colors.blueGrey[900],
                              child: Text('ADD', style: TextStyle(color: Colors.white)),
                              onPressed: () {
                                if (textFieldController.text.isNotEmpty &&
                                    selectedMemberId.isNotEmpty &&
                                    !NotAdmin &&
                                    selected) {
                                  _todoService.addTodo(
                                      selectedMemberId,
                                      textFieldController.text.trim(),
                                      selectedGroupId,
                                      selectedGroupName);
                                  Navigator.pop(context);
                                  textFieldController.clear();
                                  selected = false;
                                } else if (NotAdmin &&
                                    textFieldController.text.isNotEmpty &&
                                    selectedMemberId.isNotEmpty) {
                                  notAdmin();
                                } else if (textFieldController.text.isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Task can\'t be empty'),
                                      duration: Duration(seconds: 2),
                                    ),
                                  );
                                } else if (selectedMemberId.isEmpty || !selected) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                          'a member must be selected before adding task'),
                                      duration: Duration(seconds: 2),
                                    ),
                                  );
                                }
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget buildMemberTile(bool isChecked, String memberName, String memberId, VoidCallback tapped,
      VoidCallback notTapped) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.05),
      child: Row(
        children: [
          Theme(
            data: this.mounted ? Theme.of(context).copyWith(
              unselectedWidgetColor: Colors.grey[300],
            ) : null!,
            child: Checkbox(
              value: isChecked,
              onChanged: (bool? value) {
                if (!isChecked) {
                  tapped();
                } else {
                  notTapped();
                }
              },
            ),
          ),
          Expanded(
            child: Container(
              padding: EdgeInsets.only(left: MediaQuery.of(context).size.width * 0.046),
              margin: EdgeInsets.all(2.5),
              decoration: BoxDecoration(
                color: Colors.cyan[800],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: MediaQuery.of(context).size.width * 0.03),
                child: Text(
                  memberName,
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }



  Future<void> fetchUserName() async {
    String userid = FirebaseAuth.instance.currentUser!.uid;
    try {
      DataSnapshot userSnapshot = await usersRef.child(userid).child('username').get();
      if (this.mounted) { setState(() {
        MemberName = userSnapshot.value.toString();
      });
      } } catch (error) {
      print('Error fetching member name: $error');
    }
  }

  // Future<void> fetchGoogleUserName() async {
  //  String googleUserId = GoogleSignIn().currentUser!.id;
  //  try {
  //    DataSnapshot userSnapshot = await usersRef.child(googleUserId).child('username').get();
  //   googleMemberName = userSnapshot.value.toString();
  //  } catch (error) {
  //    print('Error fetching member name: $error');
  //  }
  // }


  void notAllowed() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.blueGrey[800],
          content: Text(
            'You are not authorized to complete this action',
            style: TextStyle(
                color: Colors.white, fontSize: 18),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                'Ok',
                style: TextStyle(
                    color: Colors.white, fontSize: 18),
              ),
            )
          ],
        );
      },
    );
  }

  void notMember(){
    showDialog(context: context, builder: (context){
      return AlertDialog(
        backgroundColor: Colors.blueGrey[800],
        content: Text('You are not part of this group',style: TextStyle(
            color: Colors.white,
            fontSize: 18
        ),),
        actions: [
          TextButton(onPressed: (){
            Navigator.pop(context);
          }, child: Text('Ok',style: TextStyle(
              color: Colors.white,
              fontSize: 18
          ),))
        ],
      );
    });
  }

  void noGroup(){
    showDialog(context: context, builder: (context){
      return AlertDialog(
        backgroundColor: Colors.blueGrey[800],
        content: Text('Create a group to assign tasks to its members',style: TextStyle(
            color: Colors.white,
            fontSize: 18
        ),),
        actions: [
          TextButton(onPressed: (){
            Navigator.pop(context);
          }, child: Text('Ok',style: TextStyle(
              color: Colors.white,
              fontSize: 18
          ),))
        ],
      );
    });
  }

  void notAdmin(){
    showDialog(context: context, builder: (context){
      return AlertDialog(
        backgroundColor: Colors.blueGrey[800],
        content: Text('You can\'t assign a task since you are not a admin of this group',style: TextStyle(
            color: Colors.white,
            fontSize: 18
        ),),
        actions: [
          TextButton(onPressed: (){
            Navigator.pop(context);
          }, child: Text('Ok',style: TextStyle(
              color: Colors.white,
              fontSize: 18
          ),))
        ],
      );
    });
  }

  Future<void> _showGroupDialog() async {
    List<Widget> widgets = await _buildGroupWidgets();
    showDialog(
      context: context,
      builder: (context){
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          backgroundColor: Colors.blueGrey[800],
          title: Text(
            groupDetails.values.isNotEmpty? 'Your Groups:' : 'No Groups',
            style: TextStyle(
              color: Colors.white,
            ),
          ),
          content: SingleChildScrollView(
            child: Column(
              children: widgets,
            ),
          ),
        );
      },
    );
  }

  Future<List<Widget>> _buildGroupWidgets() async {
    List<Widget> widgets = [];
    // fetchGroupDetails();

    for (var entry in groupDetails.entries) {
      bool isMember = await isUserMember(entry.key);
      if (isMember ) {
        widgets.add(
          GestureDetector(
            onTap: () async {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => GroupMembersScreen(entry.key,
                      fetchTodos,
                      entry.value,
                      fetchGroupDetails),
                ),
              );
            },
            child: Container(
              margin: EdgeInsets.all(4),
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.blueGrey[900],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  entry.value,
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),
        );
      }
    } return widgets;
  }

  Future<bool> CheckIfGroupExists(String groupName) async {
    DatabaseReference groupsRef = FirebaseDatabase.instance.ref().child('groups');

    DataSnapshot snapshot = await groupsRef.orderByChild('groupName').equalTo(groupName).get();

    return snapshot.value != null;
  }


  Future<void> uploadImage(File? pickedImage) async {
    if(pickedImage== null) return;

    final storage= FirebaseStorage.instance;
    final fileName = DateTime.now().millisecondsSinceEpoch.toString();
    final storageRef= storage.ref().child('ProfileImage/$fileName');
    final uploadedTask= storageRef.putFile(pickedImage);

    await uploadedTask.whenComplete(() async {
      final url= await storageRef.getDownloadURL();
      await usersRef.child(FirebaseAuth.instance.currentUser!.uid).update({
        'imageLink': url,
      });
    });
  }


  Future<void> getImages()async{
    try{
      subscription= usersRef.child(FirebaseAuth.instance.currentUser!.uid).onValue.listen((data)
      {
        if (data.snapshot.value != null) {
          Map<dynamic, dynamic> imageMap = data.snapshot.value as LinkedHashMap;
          profileImage image = profileImage(
            imageLink: imageMap ['imageLink'],);
          setState(() {
            userData = image;
          });

        }
        else{

        }
      });
    }  catch(error){
      print(error);
    }
  }
}


class Todo {
  final String taskId;
  final String task;
  final String assignedUserId;
  bool completed;
  final int createdAt;
  final String assignedMemberName;
  final String groupId;
  final String groupName;

  Todo({
    required this.taskId,
    required this.task,
    required this.assignedUserId,
    required this.completed,
    required this.createdAt,
    required this.assignedMemberName,
    required this.groupId,
    required this.groupName,
  });
}

class Member {
  final String memberId;
  final String memberName;

  Member({required this.memberId, required this.memberName});

  factory Member.fromSnapshot(DataSnapshot snapshot) {
    return Member(
      memberId: snapshot.key ?? '',
      memberName: snapshot.value.toString(),
    );
  }
}

class myImagePicker{
  Future<File?> pickNewImage({
    double x= 1,
    double y= 1,
    ImageSource imageSource= ImageSource.gallery,
  }) async {
    XFile? file= await ImagePicker().pickImage(source: imageSource);
    if(file== null) return null;

    final CroppedFile? croppedFile = await ImageCropper().cropImage(sourcePath: file.path,
        aspectRatio: CropAspectRatio(ratioX: x, ratioY: y));

    return croppedFile != null ? File(croppedFile.path) : null;
  }
}

class profileImage{
  final String imageLink;

  profileImage({required this.imageLink});
}