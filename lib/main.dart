import 'package:flutter/material.dart';
import 'package:retangulo/screens/retangulo_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Retângulo',
      home: RetanguloScreen()
    );
  }
}
