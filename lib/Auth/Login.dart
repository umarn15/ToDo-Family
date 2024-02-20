import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:untitled/Auth/ForgotPassword.dart';
import 'package:untitled/Auth/SignUp.dart';
import 'package:untitled/ToDo/homescreen.dart';
import 'package:google_sign_in/google_sign_in.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  GlobalKey<FormState> authKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool hidePass = true;
  bool loading = true;
  String userName = '';


  final DatabaseReference usersRef= FirebaseDatabase.instance.ref('users');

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
        key: authKey,
        child: Scaffold(
          backgroundColor: Colors.white10,
          body: loading ? Center(child: CircularProgressIndicator(
            color: Colors.white,
          )) : SingleChildScrollView(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                        padding: EdgeInsets.fromLTRB(134, 118, 86, 40),
                        child: Image.asset('lib/Assets/user.png',
                            height: 142)
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 0, horizontal: 28),
                      child: Text('Log in to your account',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),),
                    ),
                    SizedBox(height: 35),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 0, horizontal: 24),
                      child: TextFormField(
                        style: TextStyle(
                            color: Colors.white
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'email is required';
                          } else if (!value.toString().contains('@')) {
                            return 'enter a valid email';
                          } else if (!value.toString().contains('.com')) {
                            return 'enter a valid email';
                          }
                          return null;
                        },
                        keyboardType: TextInputType.emailAddress,
                        controller: emailController,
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
                          ),
                        ),),
                    ),
                    SizedBox(height: 15,),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 0, horizontal: 24),
                      child:
                      TextFormField(
                        style: TextStyle(
                            color: Colors.white
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'password is required';
                          } else if (value.length < 6) {
                            return 'password should be atleast 6 characters';
                          }
                          return null;
                        },
                        controller: passwordController,
                        obscureText: hidePass,
                        decoration: InputDecoration(
                          suffixIcon: IconButton(onPressed: () {
                            setState(() {
                              hidePass = !hidePass;
                            });
                          },
                              icon: Icon(hidePass ? Icons.visibility : Icons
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
                          ),
                        ),),),
                    SizedBox(height: 6),
                    GestureDetector(onTap: () {
                      Navigator.of(context).push(MaterialPageRoute(builder: (context)=>
                          ForgotPassword()));},
                        child: Padding(
                          padding: EdgeInsets.fromLTRB(250, 4, 0, 0),
                          child: Text('Forgot Password?',
                            style: TextStyle(
                                color: Colors.white
                            ),),
                        )),
                    SizedBox(height: 24,),
                    GestureDetector(onTap: () {
                      signIn();
                    },
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            vertical: 0, horizontal: 24),
                        child: Container(
                          height: 50,
                          decoration: BoxDecoration(
                            color: Colors.indigo,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(child: Text('Log in',
                            style: TextStyle(color: Colors.white,
                                fontSize: 20),),),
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
                            //   await signInWithGoogle();
                            //   Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=>
                            //      HomeScreen()), (route) => false);
                          },
                          child: Container(
                            height: 60,
                            width: 60,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white
                            ),
                            child: Center(
                              child: Image.asset(
                                'lib/Assets/google.png',
                                height: 34,),
                            ),
                          ),
                        ),
                        SizedBox(width: 48,),
                        GestureDetector(
                          onTap: (){
                          },
                          child: Container(
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white
                            ),
                            height: 60,
                            width: 60,
                            child: Center(
                              child: Image.asset(
                                'lib/Assets/facebook.png',
                                height: 32,),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 30,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Don\'t have an account?',
                            style: TextStyle(color: Colors.white,
                                fontSize: 18)),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(MaterialPageRoute(builder: (context)=>
                                SignUp()));
                          },
                          child: Text(' Register',
                              style: TextStyle(fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  fontSize: 18)),
                        ),
                      ],
                    ),
                  ])),
        ),
      ),
    );
  }

  Future signIn() async {
    if(authKey.currentState!.validate()){
      try {
        showDialog(
            barrierDismissible: false,
            context: context, builder:(context){
          return Center(child: CircularProgressIndicator(
            color: Colors.white,
          ));
        });

        await Future.delayed(Duration(milliseconds: 50));

        await FirebaseAuth.instance.signInWithEmailAndPassword(email: emailController.text,
            password: passwordController.text);

        Navigator.pop(context);

        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=>
            HomeScreen()), (route) => false);
      } on FirebaseAuthException catch(e) { print(e);
      Navigator.pop(context);
      //if(e.code == '	There is no existing user record corresponding to the provided identifier.'){
      showDialog(context: context, builder:(context){
        return AlertDialog(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18)
          ),
          backgroundColor: Colors.blueGrey[900],
          title: Text(e.message.toString(),
              style: TextStyle(
                  color: Colors.white
              )),
          actions: [
            TextButton(onPressed: (){
              Navigator.pop(context);
            }, child:Text('OK',
              style: TextStyle(
                  color: Colors.grey[300],
                  fontSize: 16
              ),))
          ],
        );
      });
      } } }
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
//}
}