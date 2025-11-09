import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/model_selection_screen.dart';
import 'screens/results_screen.dart';

void main() {
  runApp(const VisionEvaluatorApp());
}

class VisionEvaluatorApp extends StatelessWidget {
  const VisionEvaluatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Evaluador de Algoritmos',
      theme: ThemeData(
        colorSchemeSeed: Colors.blueAccent,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
