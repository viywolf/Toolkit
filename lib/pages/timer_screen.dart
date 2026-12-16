import 'package:flutter/material.dart';
import 'package:toolkit/pages/home_screen.dart';

class TimerScreen extends StatelessWidget {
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
              Text("This is the timer page"),
              Row(
                children: [
                  TextButton(
                    child: const Text("Start"),
                    onPressed: () => {},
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