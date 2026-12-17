import 'dart:async';

import 'package:flutter/material.dart';
import 'package:toolkit/pages/home_screen.dart';

class TimerScreen extends StatefulWidget {
  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> {

  var random_text = "Timer page";

  late Timer timer;
  late int timerStartTime;

  void updateText(){
    setState(() {
      double timePassed = (DateTime.now().millisecondsSinceEpoch - timerStartTime) / 1000.0;
      random_text = timePassed.toString();
    });
  }

  void startTimer(){
    timerStartTime = DateTime.now().millisecondsSinceEpoch;
    timer = Timer(const Duration(seconds: 3), updateText);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blueAccent,
          title: const Text('Timer'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: (){
              Navigator.pop(context);
            }
          )
        ),

        body: Center(
          child: Column(
            children: [
              Text(random_text),
              Row(
                children: [
                  TextButton(
                    onPressed: startTimer,
                    child: const Text("Start"),
                  ),
                  TextButton(
                    child: const Text("Pause"),
                    onPressed: updateText,
                  )
                ]
              )
            ],
          )
        )
      )
    );
  }
}