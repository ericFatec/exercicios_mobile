import 'package:flutter/material.dart';
import 'package:tarefas/models/tarefa.dart';

class TarefaList extends StatelessWidget {
  final List<Tarefa> items;
  final void Function(int index) onDelete;
  final void Function(int index, bool value) onToggleCompleted;

  const TarefaList({
    super.key,
    required this.items,
    required this.onDelete,
    required this.onToggleCompleted,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: CheckboxListTile(
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                            Text(item.desc),
                            const SizedBox(height: 4),
                            Text(
                              'Prioridade: ${item.prioridade.name[0].toUpperCase()}${item.prioridade.name.substring(1)}',
                              style: const TextStyle(
                                fontStyle: FontStyle.italic,
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        item.completed ? 'Completa' : 'Pendente',
                        style: const TextStyle(
                          fontStyle: FontStyle.italic,
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  value: item.completed,
                  onChanged: (bool? value) =>
                      onToggleCompleted(index, value ?? false),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () => onDelete(index),
              ),
            ],
          ),
        );
      },
    );
  }
}