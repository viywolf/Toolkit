import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CalcScreen extends StatefulWidget {

  @override
  State<CalcScreen> createState() => _CalcScreenState();
}

class _CalcScreenState extends State<CalcScreen> {
  String curCalculation = "";

  late String lastOperator;

  bool isLatestInputOperator = false;

  String textOnScreen = "0";

  void showTextOnScreen(String whatToShow){
    setState(() {
      textOnScreen = whatToShow;
    });
  }

  // Clears the saved calculation, does not change visually
  void clearCalculation(){
    curCalculation = "";
    isLatestInputOperator = false;
  }

  // Deletes the last character of curCalculation
  void deleteLastInput(){
    if (curCalculation == ""){
      return;
    }
    curCalculation = curCalculation.substring(0, curCalculation.length - 1);
    showTextOnScreen(curCalculation);
  }

  void addToCalculation(String symbol){
    // symbol is a operator, not a num or decimal point
    if(double.tryParse(symbol) == null && symbol != "."){
      // Disallow a operator as the first input
      if(curCalculation == ""){
        return;
      }
      if(isLatestInputOperator){
        
      }
      else{
        curCalculation += symbol;
      }
      isLatestInputOperator = true;
      lastOperator = symbol;
    }
    else{
      isLatestInputOperator = false;
      if(curCalculation == "0"){
        curCalculation = symbol;
      }
      else{
        curCalculation += symbol;
      }
    }
    showTextOnScreen(curCalculation);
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
    //print("${firstNum} ${operator} $secNum = ${ans}");

    return ans;
  }

  void doCalculation(){
    // Each symbol is a number (e.g, 123) or operator (e.g, +)
    late String prevSymbol;
    late String curSymbol;
    // I'm assuming that this won't be inputted
    double prevNum = double.maxFinite;
    double curNum = double.maxFinite;
    String curOperator = "";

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
        if(curNum != double.maxFinite){
          prevNum = curNum;
        }
        curNum = double.parse(curSymbol);
      }
      // Else if character is a operator
      else{
        curOperator = curSymbol;
      }
      prevSymbol = curSymbol;
      i += charsToJump;

      // Do the calculation
      if(prevNum != double.maxFinite && curNum != double.maxFinite && curOperator != ""){
        double curResult = getAnswer(prevNum, curNum, curOperator);
        curNum = curResult;
        prevNum = double.maxFinite;
        curOperator = "";
        showTextOnScreen(curResult.toString());
      }
    }
    clearCalculation();
  }

  // Handles key presses
  bool _onKey(KeyEvent event){
    final key = event.logicalKey.keyLabel;

    if (event is KeyDownEvent){
      if (int.tryParse(key) != null){
        addToCalculation(key);
        return false;
      }
      if (
        key == "/" ||
        key == "*" ||
        key == "-" ||
        key == "+"
      ){
        addToCalculation(key);
      }
      if (key == "C"){
        clearCalculation();
        showTextOnScreen("0");
      }
      if (key == "Enter"){
        doCalculation();
      }
      if (key == "Backspace"){
        deleteLastInput();
      }
    }

    return false;
  }

  @override
  void initState(){
    super.initState();
    ServicesBinding.instance.keyboard.addHandler(_onKey);
  }

  @override
  void dispose(){
    ServicesBinding.instance.keyboard.removeHandler(_onKey);
    super.dispose();
  }

  final TextStyle mainTextStyle = TextStyle(
    fontSize: 24,
    color: Color.fromARGB(255, 14, 16, 119),
  );

  final ButtonStyle mainButtonStyle = ButtonStyle(
    backgroundColor: WidgetStateColor.fromMap(
      <WidgetStatesConstraint, Color>{
        WidgetState.any: Color.fromARGB(53, 147, 178, 207),
      }
    ),
  );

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
          title: const Text('Calculator'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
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
                  child: Text(textOnScreen, style: TextStyle(fontSize: 48)),
                ),
                GridView.count(
                  crossAxisCount: 4,
                  shrinkWrap: true,
                  // Calculator buttons
                  children: [
                    TextButton(
                      style: mainButtonStyle,
                      onPressed: () async {
                        addToCalculation("7");
                      }, 
                      child: Text("7", style: mainTextStyle)
                    ),
                    TextButton(
                      style: mainButtonStyle,
                      onPressed: () async {
                        addToCalculation("8");
                      }, 
                      child: Text("8", style: mainTextStyle)
                    ),
                    TextButton(
                      style: mainButtonStyle,
                      onPressed: () async {
                        addToCalculation("9");
                      }, 
                      child: Text("9", style: mainTextStyle)
                    ),
                    TextButton(
                      style: mainButtonStyle,
                      onPressed: () async {
                        addToCalculation("/");
                      }, 
                      child: Text("÷", style: mainTextStyle)
                    ),
                    TextButton(
                      style: mainButtonStyle,
                      onPressed: () async {
                        addToCalculation("4");
                      }, 
                      child: Text("4", style: mainTextStyle)
                    ),
                    TextButton(
                      style: mainButtonStyle,
                      onPressed: () async {
                        addToCalculation("5");
                      }, 
                      child: Text("5", style: mainTextStyle)
                    ),
                    TextButton(
                      style: mainButtonStyle,
                      onPressed: () async {
                        addToCalculation("6");
                      }, 
                      child: Text("6", style: mainTextStyle)
                    ),
                    TextButton(
                      style: mainButtonStyle,
                      onPressed: () async {
                        addToCalculation("*");
                      }, 
                      child: Text("×", style: mainTextStyle)
                    ),
                    TextButton(
                      style: mainButtonStyle,
                      onPressed: () async {
                        addToCalculation("1");
                      }, 
                      child: Text("1", style: mainTextStyle)
                    ),
                    TextButton(
                      style: mainButtonStyle,
                      onPressed: () async {
                        addToCalculation("2");
                      }, 
                      child: Text("2", style: mainTextStyle)
                    ),
                    TextButton(
                      style: mainButtonStyle,
                      onPressed: () async {
                        addToCalculation("3");
                      }, 
                      child: Text("3", style: mainTextStyle)
                    ),
                    TextButton(
                      style: mainButtonStyle,
                      onPressed: () async {
                        addToCalculation("-");
                      }, 
                      child: Text("-", style: mainTextStyle)
                    ),
                    TextButton(
                      style: mainButtonStyle,
                      onPressed: () async {
                        addToCalculation("0");
                      }, 
                      child: Text("0", style: mainTextStyle)
                    ),
                    TextButton(
                      style: mainButtonStyle,
                      onPressed: () async {
                        clearCalculation();
                        showTextOnScreen("0");
                      }, 
                      child: Text("C", style: mainTextStyle)
                    ),
                    TextButton(
                      style: mainButtonStyle,
                      onPressed: () async {
                        doCalculation();
                      }, 
                      child: Text("=", style: mainTextStyle)
                    ),
                    TextButton(
                      style: mainButtonStyle,
                      onPressed: () async {
                        addToCalculation("+");
                      }, 
                      child: Text("+", style: mainTextStyle)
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