// lib/main.dart
import 'package:flutter/material.dart';
import 'screens/pricing_calculator_screen.dart';

void main() {
  runApp(const ArgenixDesktopApp());
}

class ArgenixDesktopApp extends StatelessWidget {
  const ArgenixDesktopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Argenix',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.teal),
      home: const PricingCalculatorScreen(),
    );
  }
}
