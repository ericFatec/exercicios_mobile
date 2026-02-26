import 'package:flutter/material.dart';

class TemperatureInput extends StatelessWidget{
	final TextEditingController controller;

	const TemperatureInput({
		super.key,
		required this.controller,
	});

	@override
	Widget build(BuildContext context) {
		return TextField(
			controller: controller,
			keyboardType: TextInputType.number,
			decoration: const InputDecoration(
				labelText: 'Celsius',
				border: OutlineInputBorder(),
			),
		);
	}
}