import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:untitled/Auth/ForgotPassword.dart';
import 'package:untitled/Auth/SignUp.dart';
import 'package:untitled/ToDo/homescreen.dart';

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
  bool loading = false;
  String userName = '';


  final DatabaseReference usersRef= FirebaseDatabase.instance.ref('users');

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
        key: authKey,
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    MediaQuery.of(context).size.width * 0.15,
                    MediaQuery.of(context).size.height * 0.1,
                    MediaQuery.of(context).size.width * 0.1,
                    MediaQuery.of(context).size.height * 0.04,
                  ),
                  child: Image.asset(
                    'lib/Assets/user.png',
                    height: MediaQuery.of(context).size.height * 0.18,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.06),
                  child: Text(
                    'Log in to your account',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: MediaQuery.of(context).size.width * 0.06,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(height: MediaQuery.of(context).size.height * 0.05),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 0, horizontal: MediaQuery.of(context).size.width * 0.06),
                  child: TextFormField(
                    style: TextStyle(color: Colors.white),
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
                        return 'password is required';
                      } else if (value.length < 6) {
                        return 'password should be at least 6 characters';
                      }
                      return null;
                    },
                    controller: passwordController,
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
                SizedBox(height: MediaQuery.of(context).size.height * 0.003),
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => ForgotPassword()));
                  },
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(MediaQuery.of(context).size.width * 0.6,
                        MediaQuery.of(context).size.height * 0.006, 0, 0),
                    child: Text(
                      'Forgot Password?',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                SizedBox(height: MediaQuery.of(context).size.height * 0.02),
                GestureDetector(
                  onTap: signIn,
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 0, horizontal: MediaQuery.of(context).size.width * 0.06),
                    child: Container(
                      height: MediaQuery.of(context).size.height * 0.06,
                      decoration: BoxDecoration(
                        color: Colors.indigo,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          'Log in',
                          style: TextStyle(color: Colors.white, fontSize: MediaQuery.of(context).size.width * 0.05),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: MediaQuery.of(context).size.height * 0.007, horizontal: MediaQuery.of(context).size.width * 0.04),
                  child: Row(
                    children: [
                      Expanded(
                        child: Divider(
                          color: Colors.white,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.025,
                        vertical: MediaQuery.of(context).size.height * 0.006),
                        child: Text(
                          'OR',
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
                SizedBox(height: MediaQuery.of(context).size.height * 0.036),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Don\'t have an account?',
                      style: TextStyle(color: Colors.white, fontSize: MediaQuery.of(context).size.width * 0.042),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).push(MaterialPageRoute(builder: (context) => SignUp()));
                      },
                      child: Text(
                        ' Register',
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
    );
  }

  Future signIn() async {
    if (authKey.currentState!.validate()) {
      if (!mounted) return;
      setState(() {
        loading = true;
      });

      try {
        await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: emailController.text,
          password: passwordController.text,
        );

        if (!mounted) return;
        setState(() {
          loading = false;
        });

        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => HomeScreen()),
              (route) => false,
        );
      } on FirebaseAuthException catch(e) { print(e);
      if (!mounted) return;
      setState(() {
        loading = false;
      });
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
      } } else {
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
//}
}