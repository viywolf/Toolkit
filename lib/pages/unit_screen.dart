import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class UnitScreen extends StatefulWidget {

  @override
  State<UnitScreen> createState() => _UnitScreenState();
}

class _UnitScreenState extends State<UnitScreen> {
  final unitsAvailiable = [
    "millimetres", 
    "centimetres", 
    "metres",
  ];

  String dropDownValue1 = "metres";
  String dropDownValue2 = "metres";

  var textEditController1 = TextEditingController(text: "0");
  var textEditController2 = TextEditingController(text: "0");

  // Returns the converted value of the other value box
  double getConvertedValue(String thisType, String thatType, double thatVal, double thisVal, [bool changeOtherOption = true]){
    
    if (thisType == thatType){
      if (changeOtherOption){
        return thisVal;
      }
      else{
        return thatVal;
      }
    }
    
    late double valToCompare;
    if (changeOtherOption){
      valToCompare = thisVal;
    }
    else{
      valToCompare = thatVal;
      var tempVar = thatType;
      thatType = thisType;
      thisType = tempVar;
    }

    double convertedValue = -1;

    switch (thatType){
      case "millimetres":{
        switch (thisType){
          case "centimetres":{
            convertedValue = valToCompare * 10;
            break;
          }
          case "metres":{
            convertedValue = valToCompare * 1000;
            break;
          }
        }
        break;
      }
      case "centimetres":{
        switch (thisType){
          case "millimetres":{
            convertedValue = valToCompare / 10;
            break;
          }
          case "metres":{
            convertedValue = valToCompare * 100;
            break;
          }
        }
        break;
      }
      case "metres":{
        switch (thisType){
          case "millimetres":{
            convertedValue = valToCompare / 1000;
            break;
          }
          case "centimetres":{
            convertedValue = valToCompare / 100;
            break;
          }
        }
        break;
      }
    }

  return ((convertedValue * 1000).roundToDouble() / 1000);
  }

  void updateCalculation(String newValue, int buttonNo, [bool changeOtherOptionBox = true]){
    if (newValue == "") return;
    if (changeOtherOptionBox){
      switch (buttonNo){
        case 1:{
          if (textEditController2.text == "0"){
            textEditController2.text = newValue;
          }
          double otherOptionVal = double.parse(textEditController2.text);
          double thisOptionVal = double.parse(newValue);
          String otherOptionType = dropDownValue2;
          String thisOptionType = dropDownValue1;

          late double newOtherVal;

          newOtherVal = getConvertedValue(thisOptionType, otherOptionType, otherOptionVal, thisOptionVal);
          textEditController2.text = newOtherVal.toString();

          break;
        }
        case 2:{
          if (textEditController1.text == "0"){
            textEditController1.text = newValue;
          }
          double otherOptionVal = double.parse(textEditController1.text);
          double thisOptionVal = double.parse(newValue);
          String otherOptionType = dropDownValue1;
          String thisOptionType = dropDownValue2;

          late double newOtherVal;

          newOtherVal = getConvertedValue(thisOptionType, otherOptionType, otherOptionVal, thisOptionVal);
          textEditController1.text = newOtherVal.toString();

          break;
        }
      }
    }
    else{
      switch (buttonNo){
        case 1:{
          if (textEditController2.text == "0"){
            textEditController2.text = newValue;
          }
          double otherOptionVal = double.parse(textEditController2.text);
          double thisOptionVal = double.parse(newValue);
          String otherOptionType = dropDownValue2;
          String thisOptionType = dropDownValue1;

          late double newThisVal;

          newThisVal = getConvertedValue(thisOptionType, otherOptionType, otherOptionVal, thisOptionVal, false);

          textEditController1.text = newThisVal.toString();

          break;
        }
        case 2:{
          if (textEditController1.text == "0"){
            textEditController1.text = newValue;
          }
          double otherOptionVal = double.parse(textEditController1.text);
          double thisOptionVal = double.parse(newValue);
          String otherOptionType = dropDownValue1;
          String thisOptionType = dropDownValue2;

          late double newThisVal;

          newThisVal = getConvertedValue(thisOptionType, otherOptionType, otherOptionVal, thisOptionVal, false);
          textEditController2.text = newThisVal.toString();

          break;
        }
      }
    }
    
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
          title: const Text('Unit Converter'),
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
              Text(
                "Unit Converter",
                style: TextStyle(
                  fontSize: 40,
                ),
              ),
              Text(
                "Select a unit to see the conversion between them.",
                style: TextStyle(
                  fontSize: 18,
                ),
              ),
              SizedBox(
                height: 200,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      SizedBox(
                        width: 200,
                        child: DropdownButton(
                          value: dropDownValue1,
                          items: unitsAvailiable.map((String item){
                            return DropdownMenuItem(value: item, child: Text(item));
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              dropDownValue1 = newValue!;
                              updateCalculation(textEditController1.text, 1, false);
                            });
                          }
                        ),
                      ),
                      SizedBox(
                        width: 200,
                        child: TextField(
                          controller: textEditController1,
                          decoration: InputDecoration(labelText: "Value 1"),
                          keyboardType: TextInputType.numberWithOptions(decimal: true),
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,3}'))
                          ],
                          onChanged: (String newValue){
                            setState(() {
                              updateCalculation(newValue, 1);
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      SizedBox(
                        width: 200,
                        child: DropdownButton(
                          value: dropDownValue2,
                          items: unitsAvailiable.map((String item){
                            return DropdownMenuItem(value: item, child: Text(item));
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              dropDownValue2 = newValue!;
                              updateCalculation(textEditController2.text, 2, false);
                            });
                          }
                        ),
                      ),
                      SizedBox(
                        width: 200,
                        child: TextField(
                          controller: textEditController2,
                          decoration: InputDecoration(labelText: "Value 2"),
                          keyboardType: TextInputType.numberWithOptions(decimal: true),
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,3}'))
                          ],
                          onChanged: (String newValue){
                            setState(() {
                              updateCalculation(newValue, 2);
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        )
      ),
    );
  }
}