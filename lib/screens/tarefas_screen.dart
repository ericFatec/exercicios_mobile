import 'package:tarefas/models/tarefa.dart';
import 'package:tarefas/widgets/tarefa_list.dart';
import 'package:flutter/material.dart';
import 'package:tarefas/widgets/text_input.dart';

class TarefasScreen extends StatefulWidget{
  const TarefasScreen({super.key});

  @override
  _TarefasScreenState createState() => _TarefasScreenState();
}

class _TarefasScreenState extends State<TarefasScreen> {
  final _controller1 = TextEditingController();
  final _controller2 = TextEditingController();
  Prioridade _selectedPriority = Prioridade.baixa;

  String _result = '';

  List<Tarefa> tarefas = [];

  void _addToList(String name, String desc) {
    if (name.isEmpty) return;

    tarefas.add(Tarefa(name: name, desc: desc, prioridade: _selectedPriority));

    _controller1.clear();
    _controller2.clear();
    setState(() => _result = 'Tarefa "${tarefas.last.name}" adicionada à lista!');
  }

  void _deleteItem(int index) {
    final removedItem = tarefas[index].name;
    
    tarefas.removeAt(index);

    setState(() => _result = 'Tarefa "$removedItem" removida da lista!');
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculadora de Média Aritmética')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextInput(controller: _controller1, label: 'Tarefa'),
            const SizedBox(height: 8),
            TextInput(controller: _controller2, label: 'Descrição'),
            const SizedBox(height: 8),
            RadioGroup<Prioridade>(
              groupValue: _selectedPriority,
              onChanged: (Prioridade? v) {
                if (v != null) {
                  setState(() => _selectedPriority = v);
                }
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Radio<Prioridade>(value: Prioridade.baixa), Text('Baixa'),
                  Radio<Prioridade>(value: Prioridade.media), Text('Média'),
                  Radio<Prioridade>(value: Prioridade.alta), Text('Alta'),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: () => _addToList(_controller1.text, _controller2.text),
              child: const Text('Adicionar Tarefa'),
            ),
            const SizedBox(height: 16),
            Text(_result, style: const TextStyle(fontSize: 20)),
            
            Expanded(
              child: TarefaList(
                items: tarefas,
                onDelete: (index) => _deleteItem(index),
                onToggleCompleted: (index, value) {
                  setState(() {
                    tarefas[index].completed = value;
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