import 'package:flutter/material.dart';
import 'package:compras/screens/compras_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lista de Compras',
      home: ComprasScreen()
    );
  }
}
