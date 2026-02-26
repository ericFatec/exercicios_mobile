import 'package:flutter/material.dart';
import 'package:retangulo/services/calculator_service.dart';
import 'package:retangulo/widgets/numbers_input.dart';

class RetanguloScreen extends StatefulWidget{
  const RetanguloScreen({super.key});

  @override
  _RetanguloScreenState createState() => _RetanguloScreenState();
}

class _RetanguloScreenState extends State<RetanguloScreen> {
  final _largura = TextEditingController();
  final _altura = TextEditingController();

  String _result = '';

  void _calculateArea() {
    final nums = [
      double.tryParse(_largura.text),
      double.tryParse(_altura.text),
    ];

    if (nums.contains(null)) {
      setState(() => _result = 'Preencha todos os campos!');
      return;
    }

    final area = CalculatorService.calculateArea(nums.cast<double>());
    setState(() => _result = 'Área do retângulo: ${area.toStringAsFixed(2)}');
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculadora de Área')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            NumbersInput(controller: _largura, label: 'Largura'),
            const SizedBox(height: 8),
            NumbersInput(controller: _altura, label: 'Altura'),
            const SizedBox(height: 8),
            ElevatedButton(onPressed: _calculateArea, child: const Text('Calcular Área')),
            const SizedBox(height: 16),
            Text(_result, style: const TextStyle(fontSize: 20))
          ],
        )
      )
    );
  }
}