import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final emailController= TextEditingController();
  bool loading= true;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  Future passwordReset () async {
    setState(() {
      loading= true;
    });
    try{
      await FirebaseAuth.instance.sendPasswordResetEmail(email: emailController.text.trim());
      setState(() {
        loading= false;
      });
      showDialog(context: context, builder: (context){
        return AlertDialog(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18)
          ),
          backgroundColor: Colors.blueGrey[800],
          content: Text('Link has been sent to your email',
            style: TextStyle(
                color: Colors.white,
                fontSize: 18
            ),),
          actions: [
            TextButton(onPressed: (){
              Navigator.pop(context);
            }, child: Text('Ok',style: TextStyle(
                color: Colors.white
            ),))
          ],
        );
      });
    } on FirebaseAuthException catch(e){
      setState(() {
        loading= false;
      });
      print(e);
      showDialog(context: context, builder: (context){
        return AlertDialog(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18)
          ),
          backgroundColor: Colors.blueGrey[800],
          content: Text(e.message.toString(),
            style: TextStyle(
                color: Colors.white,
                fontSize: 18
            ),),
          actions: [
            TextButton(onPressed: (){
              Navigator.pop(context);
            }, child: Text('Ok',style: TextStyle(
              color: Colors.white
            ),))
          ],
        );
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          elevation: 0,
          title: Padding(
            padding: EdgeInsets.only(left: 6.0),
            child: Text('Reset your Password'),
          ),
          backgroundColor: Colors.blueGrey[900],
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.fromLTRB(14, 120, 12, 50),
            child: Column(
              children: [
                Text('Enter your email below so we can send you a link',
                  style: TextStyle(
                      fontSize: 19,
                      color: Colors.white
                  ),),
                SizedBox(height: 16),
                TextFormField(
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 18
                  ),
                  cursorColor: Colors.grey[200],
                  keyboardType: TextInputType.emailAddress,
                  controller: emailController,
                  decoration: InputDecoration(hintText: 'Email',
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.grey.shade200)
                    ),
                    focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.grey.shade200)
                    ),
                  ),),
                SizedBox(height: 10),
                MaterialButton(onPressed: passwordReset,
                    child: Text('Reset Password',
                      style: TextStyle(
                          color: Colors.white
                      ),),
                    color: Colors.blueGrey[800])
              ],
            ),
          ),
        ),
      ),
    );
  }
}