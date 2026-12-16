import 'dart:async';

import 'package:flutter/material.dart';

void main() {
  runApp( MyApp() );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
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
                print("pressed");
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