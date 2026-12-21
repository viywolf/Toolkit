import 'package:flutter/material.dart';

class CalcScreen extends StatelessWidget {

  String curCalculation = "";

  void addToCalculation(String symbol){
    curCalculation += symbol;
  }

  double getAnswer(double firstNum, double secNum, String operator){
    late double ans;

    switch (operator){
      case "+":{
        ans = firstNum + secNum;
        break;
      }
      case "-":{
        ans = firstNum - secNum;
        break;
      }
      case "*":{
        ans = firstNum * secNum;
        break;
      }
      case "/":{
        ans = firstNum / secNum;
        break;
      }
    }

    return ans;
  }

  dynamic doCalculation(){
    // Each symbol is a number (e.g, 123) or operator (e.g, +)
    late String prevSymbol;
    late String curSymbol;

    for(int i = 0; i < curCalculation.length; i++){
      int charsToJump = 0;
      curSymbol = curCalculation[i];
      // If the current character is a number
      if (int.tryParse(curSymbol) != null){
        for(int j = i + 1; j < curCalculation.length; j++){
          if(int.tryParse(curCalculation[j]) != null || curCalculation == "."){
            curSymbol += curCalculation[j];
            charsToJump += 1;
          }
          else{
            break;
          }
        }
      }
      // Else if character is a operator
      else{

      }
      prevSymbol = curSymbol;
      i += charsToJump;
      print(curSymbol);
    }
    curCalculation = "";
  }

  final double buttonFontSize = 24;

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
            height: 800,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text("data", style: TextStyle(fontSize: 30)),
                ),
                GridView.count(
                  crossAxisCount: 4,
                  shrinkWrap: true,
                  children: [
                    TextButton(
                      onPressed: () async {
                        addToCalculation("7");
                      }, 
                      child: Text("7", style: TextStyle(fontSize: buttonFontSize))
                    ),
                    TextButton(
                      onPressed: () async {
                        addToCalculation("8");
                      }, 
                      child: Text("8", style: TextStyle(fontSize: buttonFontSize))
                    ),
                    TextButton(
                      onPressed: () async {
                        addToCalculation("9");
                      }, 
                      child: Text("9", style: TextStyle(fontSize: buttonFontSize))
                    ),
                    TextButton(
                      onPressed: () async {
                        addToCalculation("/");
                      }, 
                      child: Text("÷", style: TextStyle(fontSize: buttonFontSize))
                    ),
                    TextButton(
                      onPressed: () async {
                        addToCalculation("4");
                      }, 
                      child: Text("4", style: TextStyle(fontSize: buttonFontSize))
                    ),
                    TextButton(
                      onPressed: () async {
                        addToCalculation("5");
                      }, 
                      child: Text("5", style: TextStyle(fontSize: buttonFontSize))
                    ),
                    TextButton(
                      onPressed: () async {
                        addToCalculation("6");
                      }, 
                      child: Text("6", style: TextStyle(fontSize: buttonFontSize))
                    ),
                    TextButton(
                      onPressed: () async {
                        addToCalculation("/");
                      }, 
                      child: Text("×", style: TextStyle(fontSize: buttonFontSize))
                    ),
                    TextButton(
                      onPressed: () async {
                        addToCalculation("1");
                      }, 
                      child: Text("1", style: TextStyle(fontSize: buttonFontSize))
                    ),
                    TextButton(
                      onPressed: () async {
                        addToCalculation("2");
                      }, 
                      child: Text("2", style: TextStyle(fontSize: buttonFontSize))
                    ),
                    TextButton(
                      onPressed: () async {
                        addToCalculation("3");
                      }, 
                      child: Text("3", style: TextStyle(fontSize: buttonFontSize))
                    ),
                    TextButton(
                      onPressed: () async {
                        addToCalculation("-");
                      }, 
                      child: Text("-", style: TextStyle(fontSize: buttonFontSize))
                    ),
                    TextButton(
                      onPressed: () async {
                        addToCalculation("0");
                      }, 
                      child: Text("0", style: TextStyle(fontSize: buttonFontSize))
                    ),
                    TextButton(
                      onPressed: () async {
                        addToCalculation(".");
                      }, 
                      child: Text(".", style: TextStyle(fontSize: buttonFontSize))
                    ),
                    TextButton(
                      onPressed: () async {
                        doCalculation();
                      }, 
                      child: Text("=", style: TextStyle(fontSize: buttonFontSize))
                    ),
                    TextButton(
                      onPressed: () async {
                        addToCalculation("+");
                      }, 
                      child: Text("+", style: TextStyle(fontSize: buttonFontSize))
                    ),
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