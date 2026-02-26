import 'package:flutter/material.dart';

class CompraList extends StatelessWidget {
  final List<Map<String, dynamic>> items;
  final void Function(int index) onDelete;
  final void Function(int index, bool value) onToggleBought;

  const CompraList({
    super.key,
    required this.items,
    required this.onDelete,
    required this.onToggleBought,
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
                      Text(item['name']),
                      Text(
                        item['bought'] ? 'Comprado' : 'Não comprado',
                        style: const TextStyle(
                          fontStyle: FontStyle.italic,
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  value: item['bought'],
                  onChanged: (bool? value) =>
                      onToggleBought(index, value ?? false),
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