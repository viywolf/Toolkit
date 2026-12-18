import 'dart:async';

import 'package:flutter/material.dart';
import 'package:toolkit/pages/home_screen.dart';

class TimerScreen extends StatefulWidget {
  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> {

  var timeDisplayed = "0.00";
  var isTimerRunning = false;

  late Timer timer;
  late int timerStartTime;

  String getTimePassed(){
    double timePassed = (DateTime.now().millisecondsSinceEpoch - timerStartTime) / 1000.0;
    return timePassed.toString();
  }

  void startTimer(){
    timerStartTime = DateTime.now().millisecondsSinceEpoch;
    isTimerRunning = true;
  }

  void pauseTimer(){
    isTimerRunning = false;
    print("[ause]");
  }

  @override
  void initState() {
    timer = Timer.periodic(const Duration(milliseconds: 1), 
    (timer) => setState(() {
      if (isTimerRunning == true){
        print("Timer is running");
        timeDisplayed = getTimePassed();
      }
    }));
    super.initState();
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
              Text(
                timeDisplayed,
                style: TextStyle(
                  fontSize: 40,
                )
              ),
              Row(
                children: [
                  TextButton(
                    onPressed: startTimer,
                    child: const Text("Start"),
                  ),
                  TextButton(
                    onPressed: pauseTimer,
                    child: const Text("Pause"),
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