import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/task.dart';
import '../state/task_list_providers.dart';

class TaskEditPage extends ConsumerStatefulWidget {
  const TaskEditPage({super.key, this.task});

  final Task? task;

  @override
  ConsumerState<TaskEditPage> createState() => _TaskEditPageState();
}

class _TaskEditPageState extends ConsumerState<TaskEditPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late bool _completed;

  @override
  void initState() {
    super.initState();
    _titleController =
        TextEditingController(text: widget.task?.title ?? '');
    _completed = widget.task?.completed ?? false;
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final notifier = ref.read(taskListNotifierProvider.notifier);
    final title = _titleController.text.trim();

    if (widget.task == null) {
      await notifier.createTask(title);
    } else {
      await notifier.updateTask(
        widget.task!.copyWith(
          title: title,
          completed: _completed,
        ),
      );
    }

    if (mounted) {
      Navigator.of(context).pop<Task>(widget.task);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.task != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Task' : 'Create Task'),
      ),
      body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final maxWidth =
              constraints.maxWidth > 600 ? 500.0 : constraints.maxWidth;

          return Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxWidth),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      TextFormField(
                        controller: _titleController,
                        decoration: const InputDecoration(
                          labelText: 'Title',
                        ),
                        maxLines: 2,
                        validator: (String? value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter title';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      if (isEditing)
                        SwitchListTile(
                          title: const Text('Completed'),
                          value: _completed,
                          onChanged: (bool value) {
                            setState(() {
                              _completed = value;
                            });
                          },
                        ),
                      const Spacer(),
                      FilledButton(
                        onPressed: _save,
                        child: Text(isEditing ? 'Save' : 'Create'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

