import 'package:flutter/material.dart';
import 'package:media_aritmetica/services/calculator_service.dart';
import 'package:media_aritmetica/widgets/numbers_input.dart';

class MediasScreen extends StatefulWidget{
  const MediasScreen({super.key});

  @override
  _MediasScreenState createState() => _MediasScreenState();
}

class _MediasScreenState extends State<MediasScreen> {
  final _controller1 = TextEditingController();
  final _controller2 = TextEditingController();
  final _controller3 = TextEditingController();

  String _result = '';

  void _calculateAverage() {
    final nums = [
      double.tryParse(_controller1.text),
      double.tryParse(_controller2.text),
      double.tryParse(_controller3.text),
    ];

    if (nums.contains(null)) {
      setState(() => _result = 'Preencha todos os campos!');
      return;
    }

    final avg = CalculatorService.average(nums.cast<double>());
    setState(() => _result = 'Média: ${avg.toStringAsFixed(2)}');
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculadora de Média Aritmética')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            NumbersInput(controller: _controller1, label: 'Nota 1'),
            const SizedBox(height: 8),
            NumbersInput(controller: _controller2, label: 'Nota 2'),
            const SizedBox(height: 8),
            NumbersInput(controller: _controller3, label: 'Nota 3'),
            const SizedBox(height: 8),
            ElevatedButton(onPressed: _calculateAverage, child: const Text('Calcular')),
            const SizedBox(height: 16),
            Text(_result, style: const TextStyle(fontSize: 20))
          ],
        )
      )
    );
  }
}