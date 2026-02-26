import 'package:flutter/material.dart';

import 'task.dart';

class TaskStatsSheet extends StatelessWidget {
  final List<Task> tasks;

  const TaskStatsSheet({super.key, required this.tasks});

  @override
  Widget build(BuildContext context) {
    final total = tasks.length;
    final completed = tasks.where((t) => t.isCompleted).length;
    final active = total - completed;

    final byCategory = <String, int>{};
    for (final t in tasks) {
      final key = t.category.isEmpty ? 'Без категорії' : t.category;
      byCategory[key] = (byCategory[key] ?? 0) + 1;
    }

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Статистика',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          Text('Загальна кількість: $total'),
          Text('Виконано: $completed'),
          Text('Невиконано: $active'),
          const SizedBox(height: 16),
          const Text('По категоріях:'),
          const SizedBox(height: 8),
          ...byCategory.entries.map(
            (e) => Text('${e.key}: ${e.value}'),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

