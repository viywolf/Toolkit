import 'package:flutter/material.dart';

class NotesScreen extends StatelessWidget {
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
          title: const Text('Notes'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: (){
              Navigator.pop(context);
            }
          )
        ),
        body: Padding(
          padding: EdgeInsetsGeometry.all(40),
          child: GridView.count(
            crossAxisCount: 3,
            children: [
              Text("Page under construction"),
              TextField(

              ),
              Container(
                child: Text(
                  "Text",
                  style: TextStyle(
                    fontSize: 24,
                  ),
                ),
              ),
            ],
          ),
        ),
      )
    );
  }
}