import 'package:flutter/material.dart';
import 'package:toolkit/pages/timer_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blueAccent,
          title: const Text('Toolkit')
        ),

        body: GridView.count(
          crossAxisCount: 4,
          mainAxisSpacing: 5,
          children: [
            TextButton(
              onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) => TimerScreen()));
              }, 
              child: Icon(Icons.add_alarm, size: 100),
            ),
            TextButton(
              onPressed: (){
                print("pressed");
              }, 
              child: Icon(Icons.add_alarm, size: 100),
            )
          ],
        ),
      )
    );
  }
}