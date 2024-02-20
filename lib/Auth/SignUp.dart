import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:untitled/Auth/Login.dart';
import 'package:untitled/ToDo/homescreen.dart';
import 'package:firebase_messaging/firebase_messaging.dart';


class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  GlobalKey<FormState> keyPass= GlobalKey<FormState>();
  final nameController = TextEditingController();
  final newEmailController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPassController = TextEditingController();

  final DatabaseReference usersRef = FirebaseDatabase.instance.ref('users');

  bool hidePass = true;
  bool confirmPass = true;
  bool loading = true;
  String userName = '';

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(Duration(milliseconds: 350), () {
      if (!mounted) return;
      setState(() {
        loading = false;
      });
    });
  }

  final auth = FirebaseAuth.instance;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Form(
        key: keyPass,
        child: Scaffold(
          backgroundColor: Colors.white10,
          body: loading ? Center(child: CircularProgressIndicator(
            color: Colors.white,
          )) : SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 166, horizontal: 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 0, horizontal: 28),
                    child: Text('Create an account',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),),
                  ),
                  SizedBox(height: 35,),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 0, horizontal: 24),
                    child: TextFormField(
                      style: TextStyle(
                          color: Colors.white
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'provide a name';
                        }
                        return null;
                      },
                      controller: nameController,
                      maxLength: 20,
                      decoration: InputDecoration(hintText: 'Name',
                        counterText: '',
                        hintStyle: TextStyle(
                            color: Colors.white60
                        ),
                        enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.blueGrey)
                        ),
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.blueGrey)
                        ),),
                    ),),
                  SizedBox(height: 15,),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 0, horizontal: 24),
                    child: TextFormField(
                      style: TextStyle(
                          color: Colors.white
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'provide an email';
                        }
                        return null;
                      },
                      keyboardType: TextInputType.emailAddress,
                      controller: newEmailController,
                      decoration: InputDecoration(hintText: 'Email',
                        hintStyle: TextStyle(
                            color: Colors.white60
                        ),
                        enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.blueGrey)
                        ),
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.blueGrey)
                        ),),
                    ),),
                  SizedBox(height: 15,),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 0, horizontal: 24),
                    child: TextFormField(
                      style: TextStyle(
                          color: Colors.white
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'provide a password';
                        } else if (value.length < 6) {
                          return 'password should be atleast 6 characters';
                        }
                        return null;
                      },
                      controller: newPasswordController,
                      obscureText: hidePass,
                      decoration: InputDecoration(
                        suffixIcon: IconButton(onPressed: () {
                          setState(() {
                            hidePass = !hidePass;
                          });
                        }, icon: Icon(hidePass ? Icons.visibility : Icons
                            .visibility_off,
                          color: Colors.grey[200],)),
                        hintText: 'Password',
                        hintStyle: TextStyle(
                            color: Colors.white60
                        ),
                        enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.blueGrey)
                        ),
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.blueGrey)
                        ),),
                    ),),
                  SizedBox(height: 15),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 0, horizontal: 24),
                    child: TextFormField(
                      style: TextStyle(
                          color: Colors.white
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'confirm password';
                        } else if (value != newPasswordController.text) {
                          return 'the passwords do not match';
                        }
                        return null;
                      },
                      controller: confirmPassController,
                      obscureText: confirmPass,
                      decoration: InputDecoration(
                        suffixIcon: IconButton(onPressed: () {
                          setState(() {
                            confirmPass = !confirmPass;
                          });
                        }, icon: Icon(hidePass ? Icons.visibility : Icons
                            .visibility_off,
                          color: Colors.grey[200],)),
                        hintText: 'Confirm password',
                        hintStyle: TextStyle(
                            color: Colors.white60
                        ),
                        enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.blueGrey)
                        ),
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.blueGrey)
                        ),),
                    ),),
                  SizedBox(height: 24,),
                  GestureDetector(onTap: () {
                    setState(() {
                      signUp();
                    });
                  },
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 0, horizontal: 24),
                      child: Container(
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.deepPurple[800],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(child: Text('Create account',
                          style: TextStyle(color: Colors.white, fontSize: 20),),),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 14, horizontal: 12),
                    child: Row(
                        children: [
                          Expanded(
                              child: Divider(
                                color: Colors.white,
                              )
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8.0),
                            child: Text("OR", style: TextStyle(
                                color: Colors.white
                            ),),
                          ),
                          Expanded(
                              child: Divider(
                                color: Colors.white,
                              )
                          ),
                        ]
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () async {
                          //  await signInWithGoogle();
                          //  Navigator.pushAndRemoveUntil(
                          //      context, MaterialPageRoute(builder: (context) =>
                          //      HomeScreen()), (route) => false);
                        },
                        child: Container(
                          height: 64,
                          width: 64,
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white
                          ),
                          child: Center(
                            child: Image.asset(
                              'lib/Assets/google.png',
                              height: 40,),
                          ),
                        ),
                      ),
                      SizedBox(width: 48,),
                      GestureDetector(
                        onTap: () {},
                        child: Container(
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white
                          ),
                          height: 64,
                          width: 64,
                          child: Center(
                            child: Image.asset(
                              'lib/Assets/facebook.png',
                              height: 38,),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 32,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Already have an account?',
                          style: TextStyle(color: Colors.white,
                              fontSize: 18)),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushAndRemoveUntil(context, MaterialPageRoute(
                              builder: (context) => LoginScreen()), (
                              route) => false);
                        },
                        child: Text(' Log In',
                            style: TextStyle(
                                fontWeight: FontWeight.bold, color: Colors.white,
                                fontSize: 18)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future signUp() async {
    if (keyPass.currentState!.validate()) {
      try {
        showDialog(
            barrierDismissible: false,
            context: context, builder: (context) {
          return Center(child: CircularProgressIndicator(
            color: Colors.white,
          ));
        });

        await Future.delayed(Duration(milliseconds: 50));

        await FirebaseAuth.instance.createUserWithEmailAndPassword(
            email: newEmailController.text,
            password: newPasswordController.text);

        String userId = auth.currentUser!.uid;
        String username = nameController.text;
        String? token = await FirebaseMessaging.instance.getToken();
        print("FCM Token: $token");


        await usersRef.child(userId).set({
          'username': username,
          'token': token,
        });

        Navigator.pop(context);

        Navigator.pushAndRemoveUntil(
            context, MaterialPageRoute(builder: (context) => HomeScreen()), (
            route) => false);
      } on FirebaseAuthException catch (error) {
        Navigator.pop(context);
        showDialog(context: context, builder: (context) {
          return AlertDialog(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18)
            ),
            backgroundColor: Colors.blueGrey[900],
            title: Text(error.message.toString(),
              style: TextStyle(
                  color: Colors.white
              ),),
            actions: [
              TextButton(onPressed: () {
                Navigator.pop(context);
              }, child: Text('OK',
                style: TextStyle(
                    color: Colors.grey[300],
                    fontSize: 16
                ),))
            ],
          );
        });
      }
    }
  }
// Future signInWithGoogle() async {
//   final GoogleSignInAccount? gUser= await GoogleSignIn().signIn();

//  final GoogleSignInAuthentication gAuth = await gUser!.authentication;
//  final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

//  final credential = GoogleAuthProvider.credential(
//   accessToken: gAuth.accessToken,
//   idToken: gAuth.idToken,
// );
// String googleUserId = googleUser!.id;
// String username = gUser.displayName!;
//  String? token = await FirebaseMessaging.instance.getToken();
//  print("FCM Token: $token");

//  await usersRef.child(googleUserId).set({
//   'username': username,
//   'token': token,
//  });
// userName = gUser.displayName!;
//   return await FirebaseAuth.instance.signInWithCredential(credential);
//
}