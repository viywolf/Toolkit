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

  var textEditController1 = TextEditingController();
  var textEditController2 = TextEditingController();

  double getConvertedValue(String thisType, String thatType, double thisVal){
    switch (thatType){
      case "millimetres":{
        switch (thisType){
          case "millimetres":{
            return thisVal;
          }
          case "centimetres":{
            return thisVal / 10;
          }
          case "metres":{
            return thisVal / 1000;
          }
        }
        break;
      }
      case "centimetres":{
        switch (thisType){
          case "millimetres":{
            return thisVal * 10;
          }
          case "centimetres":{
            return thisVal;
          }
          case "metres":{
            return thisVal / 100;
          }
        }
        break;
      }
      case "metres":{
        switch (thisType){
          case "millimetres":{
            return thisVal * 1000;
          }
          case "centimetres":{
            return thisVal * 100;
          }
          case "metres":{
            return thisVal;
          }
        }
        break;
      }
    }

  return -1;
  }

  void updateCalculation(var newValue, int buttonNo){
    switch (buttonNo){
      case 1:{
        double thisOptionVal = double.parse(newValue);
        String otherOptionType = dropDownValue2;
        String thisOptionType = dropDownValue1;

        double newOtherVal = getConvertedValue(thisOptionType, otherOptionType, thisOptionVal);
        print(newOtherVal);
        textEditController2.text = newOtherVal.toString();

        break;
      }
      case 2:{
        textEditController1.text = "19084";
        double otherOptionVal = double.parse(textEditController1.text);
        double thisOptionVal = double.parse(newValue);
        String otherOptionType = dropDownValue1;
        String thisOptionType = dropDownValue2;
        break;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blueAccent,
          title: const Text('Unit Converter'),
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
                              updateCalculation(double.parse(textEditController1.text), 1);
                            });
                          }
                        ),
                      ),
                      SizedBox(
                        width: 200,
                        child: TextField(
                          controller: textEditController1,
                          decoration: InputDecoration(labelText: "Value 1"),
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly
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
                              updateCalculation(double.parse(textEditController2.text), 2);
                            });
                          }
                        ),
                      ),
                      SizedBox(
                        width: 200,
                        child: TextField(
                          controller: textEditController2,
                          decoration: InputDecoration(labelText: "Value 2"),
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly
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