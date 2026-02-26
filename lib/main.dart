import 'package:flutter/material.dart';
import 'package:izen_calculator/cal_ui_potrait.dart';
import 'package:izen_calculator/cal_ui_landscape.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Izen-Calculator',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const CalculatorHome(),
    );
  }
}

class CalculatorHome extends StatelessWidget {
  const CalculatorHome({super.key});

  @override
  Widget build(BuildContext context) {
    return OrientationBuilder(
      builder: (context, orientation) {
        if (orientation == Orientation.portrait) {
          return const CalculatorPotrait();
        } else {
          return const CalculatorLandscape();
        }
      },
    );
  }
}
