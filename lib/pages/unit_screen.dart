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

  void updateCalculation(var changedList){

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
                            });
                          }
                        ),
                      ),
                      SizedBox(
                        width: 200,
                        child: TextField(
                          decoration: InputDecoration(labelText: "Value 1"),
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly
                          ],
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
                            });
                          }
                        ),
                      ),
                      SizedBox(
                        width: 200,
                        child: TextField(
                          decoration: InputDecoration(labelText: "Value 2"),
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly
                          ],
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