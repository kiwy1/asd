import 'package:flutter/material.dart';

import 'task.dart';

class TaskEditPage extends StatefulWidget {
  final Task? task;

  const TaskEditPage({super.key, this.task});

  @override
  State<TaskEditPage> createState() => _TaskEditPageState();
}

class _TaskEditPageState extends State<TaskEditPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleCtrl;
  late TextEditingController _descCtrl;
  late TextEditingController _categoryCtrl;
  TaskPriority _priority = TaskPriority.medium;
  final List<String> _availableTags = [
    'Навчання',
    'Робота',
    'Особисте',
    'Важливо',
  ];
  List<String> _selectedTags = [];

  @override
  void initState() {
    super.initState();
    final t = widget.task;
    _titleCtrl = TextEditingController(text: t?.title ?? '');
    _descCtrl = TextEditingController(text: t?.description ?? '');
    _categoryCtrl = TextEditingController(text: t?.category ?? '');
    _priority = t?.priority ?? TaskPriority.medium;
    _selectedTags = List<String>.from(t?.tags ?? []);
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _categoryCtrl.dispose();
    super.dispose();
  }

  void _onSave() {
    if (!_formKey.currentState!.validate()) return;

    final now = DateTime.now();
    final existing = widget.task;

    final task = Task(
      id: existing?.id,
      title: _titleCtrl.text.trim(),
      description: _descCtrl.text.trim(),
      isCompleted: existing?.isCompleted ?? false,
      createdAt: existing?.createdAt ?? now,
      completedAt: existing?.completedAt,
      category: _categoryCtrl.text.trim(),
      priority: _priority,
      tags: _selectedTags,
    );

    Navigator.of(context).pop(task);
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.task != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Редагувати задачу' : 'Нова задача'),
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: _onSave,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _titleCtrl,
                decoration: const InputDecoration(
                  labelText: 'Назва',
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Введіть назву' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _descCtrl,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Опис',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _categoryCtrl,
                decoration: const InputDecoration(
                  labelText: 'Категорія',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              const Text('Пріоритет'),
              const SizedBox(height: 8),
              SegmentedButton<TaskPriority>(
                segments: const [
                  ButtonSegment(
                    value: TaskPriority.low,
                    label: Text('Низький'),
                  ),
                  ButtonSegment(
                    value: TaskPriority.medium,
                    label: Text('Середній'),
                  ),
                  ButtonSegment(
                    value: TaskPriority.high,
                    label: Text('Високий'),
                  ),
                ],
                selected: {_priority},
                onSelectionChanged: (set) {
                  setState(() {
                    _priority = set.first;
                  });
                },
              ),
              const SizedBox(height: 16),
              const Text('Теги'),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: _availableTags.map((tag) {
                  final selected = _selectedTags.contains(tag);
                  return FilterChip(
                    label: Text(tag),
                    selected: selected,
                    onSelected: (v) {
                      setState(() {
                        if (v) {
                          _selectedTags.add(tag);
                        } else {
                          _selectedTags.remove(tag);
                        }
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: _onSave,
                icon: const Icon(Icons.check),
                label: Text(isEditing ? 'Зберегти' : 'Створити'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

