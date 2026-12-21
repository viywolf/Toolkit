import 'package:flutter/material.dart';

class CalcScreen extends StatelessWidget {

  String curCalculation = "";

  void addToCalculation(String symbol){
    curCalculation += symbol;
  }

  dynamic doCalculation(){

  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blueAccent,
          title: const Text('Calculator'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: (){
              Navigator.pop(context);
            }
          )
        ),
        body: Center(
          child: SizedBox(
            width: 500,
            height: 500,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text("data"),
                GridView.count(
                  crossAxisCount: 4,
                  shrinkWrap: true,
                  children: [
                    TextButton(
                      onPressed: () async {
                        addToCalculation("7");
                      }, 
                      child: Text("7")
                    )
                  ],
                )
              ],
            ),
          ),
        )
      ),
    );
  }
}