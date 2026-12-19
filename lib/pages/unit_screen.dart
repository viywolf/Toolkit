import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class UnitScreen extends StatelessWidget {

  var units_availiable = [
    "A", "B", "C",
  ];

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
              Row(
                children: [
                  DropdownButton(
                    items: units_availiable.map((String items){
                      return DropdownMenuItem(value: units_availiable, child: Text(items));
                    }).toList(),
                    onChanged: updateCalculation),
                  DropdownButton(
                    items: units_availiable.map((String items){
                      return DropdownMenuItem(value: units_availiable, child: Text(items));
                    }).toList(),
                    onChanged: updateCalculation)
                ],
              ),
              Row(
                children: [
                  SizedBox(
                    width: 200,
                    child: TextField(
                      decoration: InputDecoration(labelText: "0.00"),
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 200,
                    child: TextField(
                      decoration: InputDecoration(labelText: "0.00"),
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
        )
      ),
    );
  }
}