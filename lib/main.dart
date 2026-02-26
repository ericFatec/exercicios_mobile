import 'package:flutter/material.dart';
import 'package:tarefas/screens/tarefas_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lista de Tarefas',
      home: TarefasScreen()
    );
  }
}
