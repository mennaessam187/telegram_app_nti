import 'package:flutter/material.dart';
import 'package:telegram_nti/screens/Firstbage.dart';
import 'package:telegram_nti/screens/second.dart';
import 'package:telegram_nti/screens/third.dart';

class mytube extends StatefulWidget {
  const mytube({super.key});

  @override
  State<mytube> createState() => _mytubeState();
}

class _mytubeState extends State<mytube> {
  int _selectedindex = 0;

  List<Widget> screan = [Firstbage(), second(), third()];
  void icrease(int index) {
    setState(() {
      _selectedindex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedindex,
        onTap: icrease,
        items: [
          //0
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "home"),
          //1
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "home"),
          //2
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "home"),
        ],
      ),
      body: screan[_selectedindex],
    );
  }
}
