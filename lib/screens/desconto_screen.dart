import 'package:flutter/material.dart';
import 'package:desconto/services/calculator_service.dart';
import 'package:desconto/widgets/numbers_input.dart';

class DescontoScreen extends StatefulWidget{
  const DescontoScreen({super.key});

  @override
  _DescontoScreenState createState() => _DescontoScreenState();
}

class _DescontoScreenState extends State<DescontoScreen> {
  final _value = TextEditingController();
  final _discount = TextEditingController();

  String _result = '';
  Map<String, double> products = {};

  void _calculateDiscount() {
    if (_value.text.isEmpty || _discount.text.isEmpty) {
      setState(() {
        _result = _value.text.isEmpty
            ? 'Insira um valor!'
            : 'Insira a porcentagem de desconto!';
      });
      return;
    }

    double value = double.tryParse(_value.text)!;
    double discount = double.tryParse(_discount.text)!;

    final discountedValue = CalculatorService.discount(value, discount);
    final key = 'Produto ${products.length + 1}';

    products[key] = discountedValue;
    setState(() => _result = '$key: R\$${products[key]!.toStringAsFixed(2)}');
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculadora de Média Aritmética')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text('Inserir Produto ${products.length+1}', style: const TextStyle(fontSize: 20)),
            NumbersInput(controller: _value, label: 'Valor do produto'),
            const SizedBox(height: 8),
            NumbersInput(controller: _discount, label: 'Porcentagem de desconto'),
            const SizedBox(height: 8),
            ElevatedButton(onPressed: _calculateDiscount, child: const Text('Inserir')),
            const SizedBox(height: 16),
            Text(_result, style: const TextStyle(fontSize: 20)),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Produto', style: TextStyle(fontWeight: FontWeight.bold)),
                Text('Valor final', style: TextStyle(fontWeight: FontWeight.bold))
              ]
            ),
            const Divider(),

            ...products.entries.map((entry) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(entry.key),
                  Text('R\$${entry.value.toStringAsFixed(2)}')
                ],
              ),
            ))
          ],
        )
      )
    );
  }
}