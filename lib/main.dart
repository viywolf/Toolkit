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
  int countdown = 5;
  final timer = Timer(const Duration(seconds: 2), () => print("Timer finised"));
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blueAccent,
          title: const Text('Toolkit')
        ),

        body: Center(
          child: Text(
            'Blah',
          )
          
        )
      )
    );
  }
}