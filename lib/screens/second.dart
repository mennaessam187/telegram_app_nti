import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class second extends StatefulWidget {
  const second({super.key});

  @override
  State<second> createState() => _secondState();
}

class _secondState extends State<second> {
  bool state = true;
  String? name;
  void func(bool State) {
    if (state == true) {
      state = false;
    } else
      state = true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: state == true
          ? const Color.fromARGB(255, 176, 198, 216)
          : Colors.yellowAccent,
      appBar: AppBar(
        title: Text("hellow"),
        actions: [
          Switch(
            value: state,
            onChanged: (value) {
              setState(() {
                func(state);
              });
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            alignment: Alignment.center,
            child: Text(
              "Second page ",
              style: TextStyle(
                color: Colors.red,
                fontSize: 40,
              ),
            ),
          ),
          RadioListTile(
              title: Text("menna"),
              value: "menna",
              groupValue: name,
              onChanged: (value) {
                setState(() {
                  name = value;
                });
              }),
          RadioListTile(
              title: Text("ahmed"),
              value: "ahmed",
              groupValue: name,
              onChanged: (value) {
                setState(() {
                  name = value;
                });
              }),
          RadioListTile(
              title: Text("essam"),
              value: "essam",
              groupValue: name,
              onChanged: (value) {
                setState(() {
                  name = value;
                });
              })
        ],
      ),
    );
  }
}
