import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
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
  bool loading = false;
  String userName = '';

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  final auth = FirebaseAuth.instance;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Form(
        key: keyPass,
        child: Scaffold(
          appBar: PreferredSize(preferredSize: Size.fromHeight(0), child: AppBar(
            systemOverlayStyle: SystemUiOverlayStyle(
                statusBarColor: Colors.grey[900],
                systemNavigationBarColor: Colors.grey[900]
            ),
          )),
          backgroundColor: Colors.grey[900],
          body: loading ? Center(
            child: CircularProgressIndicator(
              color: Colors.white,
            ),
          ) : SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: MediaQuery.of(context).size.height * 0.16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 0, horizontal: MediaQuery.of(context).size.width * 0.07),
                    child: Text(
                      'Create an account',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: MediaQuery.of(context).size.width * 0.06,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.035),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 0, horizontal: MediaQuery.of(context).size.width * 0.06),
                    child: TextFormField(
                      style: TextStyle(color: Colors.white),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'provide a name';
                        }
                        return null;
                      },
                      controller: nameController,
                      maxLength: 20,
                      decoration: InputDecoration(
                        hintText: 'Name',
                        counterText: '',
                        hintStyle: TextStyle(color: Colors.white60),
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
                  SizedBox(height: MediaQuery.of(context).size.height * 0.015),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 0, horizontal: MediaQuery.of(context).size.width * 0.06),
                    child: TextFormField(
                      style: TextStyle(color: Colors.white),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'provide an email';
                        }
                        return null;
                      },
                      keyboardType: TextInputType.emailAddress,
                      controller: newEmailController,
                      decoration: InputDecoration(
                        hintText: 'Email',
                        hintStyle: TextStyle(color: Colors.white60),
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
                  SizedBox(height: MediaQuery.of(context).size.height * 0.015),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 0, horizontal: MediaQuery.of(context).size.width * 0.06),
                    child: TextFormField(
                      style: TextStyle(color: Colors.white),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'provide a password';
                        } else if (value.length < 6) {
                          return 'password should be at least 6 characters';
                        }
                        return null;
                      },
                      controller: newPasswordController,
                      obscureText: hidePass,
                      decoration: InputDecoration(
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              hidePass = !hidePass;
                            });
                          },
                          icon: Icon(
                            hidePass ? Icons.visibility : Icons.visibility_off,
                            color: Colors.grey[200],
                          ),
                        ),
                        hintText: 'Password',
                        hintStyle: TextStyle(color: Colors.white60),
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
                  SizedBox(height: MediaQuery.of(context).size.height * 0.015),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 0, horizontal: MediaQuery.of(context).size.width * 0.06),
                    child: TextFormField(
                      style: TextStyle(color: Colors.white),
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
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              confirmPass = !confirmPass;
                            });
                          },
                          icon: Icon(
                            hidePass ? Icons.visibility : Icons.visibility_off,
                            color: Colors.grey[200],
                          ),
                        ),
                        hintText: 'Confirm password',
                        hintStyle: TextStyle(color: Colors.white60),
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
                  SizedBox(height: MediaQuery.of(context).size.height * 0.03),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        signUp();
                      });
                    },
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 0, horizontal: MediaQuery.of(context).size.width * 0.06),
                      child: Container(
                        height: MediaQuery.of(context).size.height * 0.06,
                        decoration: BoxDecoration(
                          color: Colors.deepPurple[800],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: Text(
                            'Create account',
                            style: TextStyle(color: Colors.white, fontSize: MediaQuery.of(context).size.width * 0.05),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: MediaQuery.of(context).size.height * 0.02, horizontal: MediaQuery.of(context).size.width * 0.04),
                    child: Row(
                      children: [
                        Expanded(
                          child: Divider(
                            color: Colors.white,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.02),
                          child: Text(
                            "OR",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                        Expanded(
                          child: Divider(
                            color: Colors.white,
                          ),
                        ),
                      ],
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
                  SizedBox(height: MediaQuery.of(context).size.height * 0.04),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Already have an account?',
                        style: TextStyle(color: Colors.white, fontSize: MediaQuery.of(context).size.width * 0.042),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => LoginScreen()), (route) => false);
                        },
                        child: Text(
                          ' Log In',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            fontSize: MediaQuery.of(context).size.width * 0.042,
                          ),
                        ),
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
      if (!mounted) return;
      setState(() {
        loading = true;
      });

      try {
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: newEmailController.text,
          password: newPasswordController.text,
        );

        String userId = FirebaseAuth.instance.currentUser!.uid;
        String username = nameController.text;
        String? token = await FirebaseMessaging.instance.getToken();
        print("FCM Token: $token");

        await usersRef.child(userId).set({
          'username': username,
          'token': token,
        });

        if (!mounted) return;
        setState(() {
          loading = false;
        });

        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => HomeScreen()),
              (route) => false,
        );
      } on FirebaseAuthException catch (error) {
        if (!mounted) return;
        setState(() {
          loading = false;
        });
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
    }  else {
      if (!mounted) return;
      setState(() {
        loading = false;
      });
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