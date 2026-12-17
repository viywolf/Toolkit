import 'package:flutter/material.dart';
import 'package:toolkit/pages/home_screen.dart';

class TimerScreen extends StatefulWidget {
  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> {

  var random_text = "Timer page";

  void update_text(){
    setState(() {
      random_text += " time";
    });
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
                    onPressed: update_text,
                    child: const Text("Start"),
                  ),
                  TextButton(
                    child: const Text("Pause"),
                    onPressed: () => {},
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