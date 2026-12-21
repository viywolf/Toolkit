import 'dart:async';

import 'package:flutter/material.dart';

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
  void dispose() {
    super.dispose();
    timer.cancel();
  }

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
          title: const Text('Timer'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: (){
              Navigator.pop(context);
            }
          )
        ),

        body: Center(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(80.0),
                child: Text(
                  timeDisplayed,
                  style: TextStyle(
                    fontSize: 80,
                  )
                ),
              ),
              SizedBox(
                width: 500.0,
                child: Row(
                  spacing: 10,
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed: startTimer,
                        style: ButtonStyle(
                          backgroundColor: WidgetStateColor.fromMap(
                            <WidgetStatesConstraint, Color>{
                              WidgetState.any: Color.fromARGB(53, 147, 178, 207),
                            }
                          ),
                        ),
                        child: const Text(
                          "Start",
                          style: TextStyle(
                            fontSize: 24,
                            color: Color.fromARGB(255, 14, 16, 119),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: TextButton(
                        onPressed: pauseTimer,
                        style: ButtonStyle(
                          backgroundColor: WidgetStateColor.fromMap(
                            <WidgetStatesConstraint, Color>{
                              WidgetState.any: Color.fromARGB(53, 147, 178, 207),
                            }
                          ),
                        ),
                        child: const Text(
                          "Pause",
                          style: TextStyle(
                            fontSize: 24,
                            color: Color.fromARGB(255, 14, 16, 119),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: TextButton(
                        onPressed: resetTimer,
                        style: ButtonStyle(
                          backgroundColor: WidgetStateColor.fromMap(
                            <WidgetStatesConstraint, Color>{
                              WidgetState.any: Color.fromARGB(53, 147, 178, 207),
                            }
                          ),
                        ),
                        child: const Text(
                          "Reset",
                          style: TextStyle(
                            fontSize: 24,
                            color: Color.fromARGB(255, 14, 16, 119),
                          ),
                        ),
                      ),
                    ),
                  ]
                ),
              )
            ],
          )
        )
      )
    );
  }
}