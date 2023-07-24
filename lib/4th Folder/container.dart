import 'package:flutter/material.dart';

class container extends StatefulWidget {
  const container({super.key});

  @override
  State<container> createState() => _containerState();
}

class _containerState extends State<container> {
  @override
  Widget build(BuildContext context) {
    return Material(
      child: Center(
        child: Container(
          padding: EdgeInsets.fromLTRB(18, 15, 0, 0),
          height: 150,
          width: 346,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.white,
            border: Border.all(
              color: Colors.grey
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text('Numero 10',
            style:TextStyle(
                fontSize: 18
            ),),
                  SizedBox(
                    width: 190,
                  ),
                  Text('4h',
                    style:TextStyle(
                        fontSize: 18
                    ),),
                ],
              ),
              SizedBox(
                height: 8,
              ),
              Text('Blog and social posts',
                style:TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),),
              SizedBox(
                height: 26,
              ),
              Row(
                children: [
                  Icon(Icons.warning),
                  SizedBox(
                    width: 8,
                  ),
                  Text('Deadline is today',
                    style:TextStyle(
                        fontSize: 20
                    ),),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
