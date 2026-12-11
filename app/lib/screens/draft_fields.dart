/// Form fields that write straight into the workout JSON map. [validate] judges the result.
library;

import 'package:flutter/material.dart';

/// An empty field removes the key. Text that is not a number stays text, so the validator reports it.
void setValue(Map<String, dynamic> map, String key, String text, {bool number = false}) {
  if (text.trim().isEmpty) {
    map.remove(key);
  } else {
    map[key] = number ? int.tryParse(text.trim()) ?? text : text;
  }
}

class DraftField extends StatelessWidget {
  const DraftField(
    this.map,
    this.name,
    this.label, {
    required this.onChanged,
    this.error,
    this.number = false,
    super.key,
  });

  final Map<String, dynamic> map;
  final String name;
  final String label;
  final String? error;
  final bool number;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) => TextFormField(
    key: ObjectKey(map),
    initialValue: map[name]?.toString() ?? '',
    keyboardType: number ? TextInputType.number : TextInputType.text,
    decoration: InputDecoration(labelText: label, errorText: error, errorMaxLines: 3),
    onChanged: (v) {
      setValue(map, name, v, number: number);
      onChanged();
    },
  );
}

/// Up, down, duplicate and delete for one item of [list]. The last item cannot be deleted.
class ItemMenu extends StatelessWidget {
  const ItemMenu({required this.labels, required this.onSelected, required this.canDelete, super.key});

  final ({String up, String down, String duplicate, String delete}) labels;
  final ValueChanged<String> onSelected;
  final bool canDelete;

  @override
  Widget build(BuildContext context) => PopupMenuButton<String>(
    onSelected: onSelected,
    itemBuilder: (_) => [
      PopupMenuItem(value: 'up', child: Text(labels.up)),
      PopupMenuItem(value: 'down', child: Text(labels.down)),
      PopupMenuItem(value: 'duplicate', child: Text(labels.duplicate)),
      PopupMenuItem(value: 'delete', enabled: canDelete, child: Text(labels.delete)),
    ],
  );
}
