import 'package:flutter/material.dart';
import 'package:media_aritmetica/screens/medias_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Média Aritmética',
      home: MediasScreen()
    );
  }
}
