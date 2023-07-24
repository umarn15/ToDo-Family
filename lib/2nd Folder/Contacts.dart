import 'package:flutter/material.dart';

class Contacts extends StatelessWidget {
  final String contact;
  const Contacts({super.key, required this.contact});

  @override
  Widget build(BuildContext context) {
    return
     Container(
       decoration: BoxDecoration(
         color: Colors.grey[400],
       ),
       child: ListTile(
         leading: Icon(Icons.perm_contact_cal),
        title: Text(contact),
        trailing: Icon(Icons.call),
    ),
     );
  }
}
