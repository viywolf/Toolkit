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
  var isTimerReset = true;

  late Timer timer;
  late int timerStartTime;
  var totalTimeElapsed = 0;
  var pauseTimeStart = 0;
  var timeSpentPaused = 0;

  String getTimePassed(){
    double timePassed = (DateTime.now().millisecondsSinceEpoch - timerStartTime - timeSpentPaused) / 1000.0;
    return timePassed.toStringAsFixed(2);
  }

  void startTimer(){
    if (isTimerReset){
      timerStartTime = DateTime.now().millisecondsSinceEpoch;
      isTimerReset = false;
    }
    else if (isTimerRunning == false){
      timeSpentPaused += DateTime.now().millisecondsSinceEpoch - pauseTimeStart;
    }
    isTimerRunning = true;
  }

  void pauseTimer(){
    isTimerRunning = false;
    totalTimeElapsed = DateTime.now().millisecondsSinceEpoch - timerStartTime;
    pauseTimeStart = DateTime.now().millisecondsSinceEpoch;
  }

  void resetTimer(){
    timerStartTime = DateTime.now().millisecondsSinceEpoch;
    timeSpentPaused = 0;
    timeDisplayed = "0.00";
    isTimerReset = true;
  }

  @override
  void initState() {
    timer = Timer.periodic(const Duration(milliseconds: 1), 
    (timer) => setState(() {
      if (isTimerRunning == true){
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
                  ),
                  TextButton(
                    onPressed: resetTimer,
                    child: const Text("Reset"),
                  ),
                ]
              )
            ],
          )
        )
      )
    );
  }
}