import 'package:flutter/material.dart';
import 'package:untitled/2nd%20Folder/Contacts.dart';

class Builder1 extends StatefulWidget {
  const Builder1({super.key});

  @override
  State<Builder1> createState() => _Builder1State();
}

class _Builder1State extends State<Builder1> {
  final List contacts= ['M Umar   03233948333','Ali   03233672333','Ahmad   03457388333',
    'Usman   03233948333','Naveed   03233948333', 'Farukh  03233948333','XSZIKSJ  03233948333',
    'DISKDO   03233948333','DIUJAWQI   03233948333','HDXASAI   03233948333','EDQWUIXI  03233948333',
    'SQISJI   03233948333','DHSUIDWQ9QW   03233948333','DHI8WQ9WQD   03233948333','M Umar   03233948333',
    'M Umar   03233948333','M Umar   03233948333','M Umar   03233948333','M Umar   03233948333','M Umar   03233948333',
    'M Umar   03233948333','M Umar   03233948333'];
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.grey.shade400,
      body: Column(
        children: [
          Expanded(
              child: ListView.builder(itemBuilder: (context, index){
                return Contacts(
                  contact: contacts[index],
                );
              },
              itemCount: contacts.length,),
            ),
        ],
      ),
      appBar: AppBar(
        title: Text('Contacts'),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
    );
  }
}
