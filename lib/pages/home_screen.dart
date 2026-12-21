import 'package:flutter/material.dart';
import 'package:toolkit/pages/timer_screen.dart';
import 'package:toolkit/pages/notes_screen.dart';
import 'package:toolkit/pages/unit_screen.dart';
import 'package:toolkit/pages/calc_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blueAccent,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 24,
            ),
          title: const Text('Toolkit')
        ),

        body: GridView.count(
          crossAxisCount: 3,
          children: [
            TextButton(
              onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) => TimerScreen()));
              }, 
              child: Icon(Icons.timer, size: 100),
            ),
            TextButton(
              onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) => NotesScreen()));
              }, 
              child: Icon(Icons.book, size: 100),
            ),
            TextButton(
              onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) => UnitScreen()));
              }, 
              child: Icon(Icons.money, size: 100),
            ),
            TextButton(
              onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) => CalcScreen()));
              }, 
              child: Icon(Icons.calculate, size: 100),
            ),
          ],
        ),
      )
    );
  }
}