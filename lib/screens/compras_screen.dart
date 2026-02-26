import 'package:compras/widgets/compra_list.dart';
import 'package:flutter/material.dart';
import 'package:compras/widgets/text_input.dart';

class ComprasScreen extends StatefulWidget{
  const ComprasScreen({super.key});

  @override
  _ComprasScreenState createState() => _ComprasScreenState();
}

class _ComprasScreenState extends State<ComprasScreen> {
  final _controller1 = TextEditingController();

  String _result = '';

  List<Map<String, dynamic>> listagem = [];

  void _addToList() {
    if (_controller1.text.isEmpty) return;
    listagem.add({
      'name': _controller1.text,
      'bought': false,
    });

    _controller1.clear();
    setState(() => _result = '${listagem.last['name']} adicionado à lista!');
  }

  void _deleteItem(int index) {
    final removedItem = listagem[index]['name'];
    
    listagem.removeAt(index);

    setState(() => _result = '$removedItem removido da lista!');
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculadora de Média Aritmética')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextInput(controller: _controller1, label: 'Item'),
            const SizedBox(height: 8),
            ElevatedButton(onPressed: _addToList, child: const Text('Adicionar Item')),
            const SizedBox(height: 16),
            Text(_result, style: const TextStyle(fontSize: 20)),
            
            Expanded(
              child: CompraList(
                items: listagem,
                onDelete: (index) => _deleteItem(index),
                onToggleBought: (index, value) {
                  setState(() {
                    listagem[index]['bought'] = value;
                  });
                },
              ),
            ),
          ],
        )
      )
    );
  }
}