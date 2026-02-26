import 'package:celsius_fahrenheit/services/converter_service.dart';
import 'package:celsius_fahrenheit/widgets/temperature_input.dart';
import 'package:flutter/material.dart';

class ConverterScreen extends StatefulWidget {
    const ConverterScreen({super.key});
    
    @override
    _ConverterScreenState createState() => _ConverterScreenState();
}

class _ConverterScreenState extends State<ConverterScreen> {
    final _controller = TextEditingController();
    String _result = '';

    void _convert() {
        final input = double.tryParse(_controller.text);
        if (input == null) {
            setState(() => _result = 'Please enter a valid number');
            return;
        }

        final output = ConverterService.celsiusToFahrenheit(input);
        setState(() => _result = '$input°C = ${output.toStringAsFixed(2)}°F');
    }

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(title: Text('Celsius -> Fahrenheit')),
            body: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                    children: [
                        TemperatureInput(controller: _controller),
                        SizedBox(height: 16),
                        ElevatedButton(onPressed: _convert, child: Text('Converter')),
                        SizedBox(height: 16),
                        Text(_result, style: TextStyle(fontSize: 20)),
                    ],
                ),
            )
        );
    }
}