import 'dart:async';

import 'package:flutter/material.dart';
import 'package:toolkit/pages/home_screen.dart';

void main() {
  runApp( MyApp() );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Toolkit",
      theme: ThemeData(
        primarySwatch: Colors.blue,
        textButtonTheme: TextButtonThemeData(
          style: ButtonStyle(
            shadowColor: WidgetStateColor.fromMap(
              <WidgetStatesConstraint, Color>{
                WidgetState.any: Color.fromARGB(255, 14, 16, 119),
              }
            )
          )
        )
      ),
      home: HomeScreen(),
    );
  }
}