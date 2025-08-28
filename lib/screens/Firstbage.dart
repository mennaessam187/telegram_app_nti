import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:telegram_nti/storu.dart';

class Firstbage extends StatefulWidget {
  const Firstbage({super.key});

  @override
  State<Firstbage> createState() => _FirstbageState();
}

class _FirstbageState extends State<Firstbage> {
  List<Widget> circle = [
    CircleAvatar(backgroundImage: AssetImage("images/mypic.jpeg"), radius: 35),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: CircleAvatar(
          backgroundImage: AssetImage("images/mypic.jpeg"),
          radius: 25,
        ),
        title: Text(
          "Chats",
          style: TextStyle(
            fontSize: 35,
            fontWeight: FontWeight.w700,
            color: Colors.black,
          ),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.camera_alt_rounded)),
          IconButton(onPressed: () {}, icon: Icon(Icons.telegram)),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Center(
              // padding: const EdgeInsets.only(bottom: 8),
              child: Container(
                width: 350,
                child: TextFormField(
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: "Search",
                    hintStyle: TextStyle(color: Colors.grey[600], fontSize: 20),
                    prefixIcon: Icon(Icons.search),
                  ),
                ),
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Row(
                  children: [
                    Container(
                      height: 100,
                      child: CircleAvatar(
                        backgroundColor: Colors.grey[300],
                        child: Icon(Icons.add, size: 35),
                        radius: 35,
                      ),
                    ),
                    SizedBox(
                      height: 100,
                      width: 700,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        physics: NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          return mystory();
                        },
                        itemCount: 50,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                //physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: 30,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundImage: AssetImage("images/mypic.jpeg"),
                      radius: 35,
                    ),
                    title: Text(
                      "Menna Essam",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                    subtitle: Text("Online"),
                    trailing: CircleAvatar(
                      radius: 7,
                      backgroundColor: Colors.blue,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
