import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class HowToUse extends StatelessWidget {
  const HowToUse({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          systemOverlayStyle: SystemUiOverlayStyle(
            statusBarColor: Colors.teal[800],
            systemNavigationBarColor: Colors.black
          ),
          backgroundColor: Colors.teal[800],
          title: Text('App description'),
        ),
        body: SingleChildScrollView(
          physics: NeverScrollableScrollPhysics(),
          child: Padding(
            padding: EdgeInsets.fromLTRB(16, 24, 12, 8),
            child: Column(
              children: [
                Text('A Todo tasks app in which a group admin assigns tasks to its members. '
                    'You can navigate to Add Groups screen by tapping on the Add group icon in Main Screen. '
                    'After creating a group, a random group code will be generated which you can access by navigating to Groups screen. '
                    'You can share that code to let other users join your group. '
                    'All the group members will be able to see tasks assigned to each user in the group. '
                    'Only the group admin can delete and edit tasks and only the assigned user can complete them. ',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 17
                ),),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
