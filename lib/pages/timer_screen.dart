import 'package:flutter/material.dart';
import 'package:toolkit/pages/home_screen.dart';

class TimerScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blueAccent,
          title: const Text('Timer')
        ),

        body: GridView.count(
          crossAxisCount: 4,
          mainAxisSpacing: 5,
          children: [
            TextButton(
              onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen()));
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