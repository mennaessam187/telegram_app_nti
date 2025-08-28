import 'package:flutter/material.dart';

class mystory extends StatelessWidget {
  const mystory({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          backgroundImage: AssetImage("images/mypic.jpeg"),
          radius: 35,
        ),
        Text("story", style: TextStyle(color: Colors.grey[300], fontSize: 15)),
      ],
    );
  }
}
