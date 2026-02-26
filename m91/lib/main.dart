import 'package:flutter/material.dart';

import 'task.dart';
import 'task_edit_page.dart';
import 'task_stats_sheet.dart';
import 'task_storage_service.dart';

void main() {
  runApp(const TodoApp());
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Todo з локальним збереженням',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const TaskListPage(),
    );
  }
}

enum TaskFilter { all, active, completed }

class TaskListPage extends StatefulWidget {
  const TaskListPage({super.key});

  @override
  State<TaskListPage> createState() => _TaskListPageState();
}

class _TaskListPageState extends State<TaskListPage> {
  final TaskStorageService _storage = TaskStorageService();
  List<Task> _tasks = [];
  TaskFilter _filter = TaskFilter.all;
  TaskSortBy _sortBy = TaskSortBy.createdDate;
  bool _sortAscending = true;
  String? _selectedCategory;

  Task? _lastDeletedTask;
  int? _lastDeletedIndex;

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    final tasks = await _storage.loadTasks();
    setState(() {
      _tasks = tasks;
    });
  }

  Future<void> _saveTasks() async {
    await _storage.saveTasks(_tasks);
  }

  Future<void> _onAddTaskPressed() async {
    final newTask = await Navigator.of(context).push<Task>(
      MaterialPageRoute(
        builder: (_) => const TaskEditPage(),
      ),
    );

    if (newTask != null) {
      setState(() {
        _tasks.add(newTask);
      });
      await _saveTasks();
    }
  }

  Future<void> _onEditTask(Task task) async {
    final updatedTask = await Navigator.of(context).push<Task>(
      MaterialPageRoute(
        builder: (_) => TaskEditPage(task: task),
      ),
    );

    if (updatedTask != null) {
      setState(() {
        final index = _tasks.indexWhere((t) => t.id == updatedTask.id);
        if (index != -1) {
          _tasks[index] = updatedTask;
        }
      });
      await _saveTasks();
    }
  }

  Future<void> _onToggleCompleted(Task task, bool? value) async {
    final updated = task.copyWith(
      isCompleted: value ?? false,
      completedAt: (value ?? false) ? DateTime.now() : null,
    );
    setState(() {
      final index = _tasks.indexWhere((t) => t.id == task.id);
      if (index != -1) {
        _tasks[index] = updated;
      }
    });
    await _saveTasks();
  }

  Future<void> _onDeleteTask(Task task) async {
    setState(() {
      _lastDeletedTask = task;
      _lastDeletedIndex = _tasks.indexWhere((t) => t.id == task.id);
      _tasks.removeWhere((t) => t.id == task.id);
    });
    await _saveTasks();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Задачу видалено'),
        action: SnackBarAction(
          label: 'Відмінити',
          onPressed: () async {
            if (_lastDeletedTask != null && _lastDeletedIndex != null) {
              setState(() {
                _tasks.insert(
                  _lastDeletedIndex!.clamp(0, _tasks.length),
                  _lastDeletedTask!,
                );
              });
              await _saveTasks();
            }
          },
        ),
      ),
    );
  }

  Future<void> _onDeleteCompleted() async {
    setState(() {
      _tasks.removeWhere((t) => t.isCompleted);
    });
    await _saveTasks();
  }

  List<Task> get _visibleTasks {
    bool? statusFilter;
    switch (_filter) {
      case TaskFilter.all:
        statusFilter = null;
        break;
      case TaskFilter.active:
        statusFilter = false;
        break;
      case TaskFilter.completed:
        statusFilter = true;
        break;
    }

    return _storage.filterAndSort(
      _tasks,
      category: _selectedCategory,
      isCompleted: statusFilter,
      sortBy: _sortBy,
      ascending: _sortAscending,
    );
  }

  void _openStats() {
    showModalBottomSheet(
      context: context,
      builder: (_) => TaskStatsSheet(tasks: _tasks),
    );
  }

  @override
  Widget build(BuildContext context) {
    final visibleTasks = _visibleTasks;
    final categories = <String>{
      for (final t in _tasks) if (t.category.isNotEmpty) t.category
    }.toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo з локальним збереженням'),
        actions: [
          IconButton(
            tooltip: 'Статистика',
            icon: const Icon(Icons.bar_chart),
            onPressed: _openStats,
          ),
          IconButton(
            tooltip: 'Видалити всі виконані',
            icon: const Icon(Icons.delete_sweep),
            onPressed: _onDeleteCompleted,
          ),
          PopupMenuButton<String>(
            tooltip: 'Сортування',
            onSelected: (value) {
              if (value == 'date') {
                setState(() => _sortBy = TaskSortBy.createdDate);
              } else if (value == 'priority') {
                setState(() => _sortBy = TaskSortBy.priority);
              } else if (value == 'asc') {
                setState(() => _sortAscending = true);
              } else if (value == 'desc') {
                setState(() => _sortAscending = false);
              }
            },
            itemBuilder: (context) => <PopupMenuEntry<String>>[
              const PopupMenuItem<String>(
                value: 'date',
                child: Text('Сортувати за датою'),
              ),
              const PopupMenuItem<String>(
                value: 'priority',
                child: Text('Сортувати за пріоритетом'),
              ),
              const PopupMenuDivider(),
              const PopupMenuItem<String>(
                value: 'asc',
                child: Text('За зростанням'),
              ),
              const PopupMenuItem<String>(
                value: 'desc',
                child: Text('За спаданням'),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(
              children: [
                ChoiceChip(
                  label: const Text('Усі'),
                  selected: _filter == TaskFilter.all,
                  onSelected: (_) => setState(() => _filter = TaskFilter.all),
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('Активні'),
                  selected: _filter == TaskFilter.active,
                  onSelected: (_) =>
                      setState(() => _filter = TaskFilter.active),
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('Виконані'),
                  selected: _filter == TaskFilter.completed,
                  onSelected: (_) =>
                      setState(() => _filter = TaskFilter.completed),
                ),
              ],
            ),
          ),
          if (categories.isNotEmpty)
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Row(
                children: [
                  FilterChip(
                    label: const Text('Всі категорії'),
                    selected: _selectedCategory == null,
                    onSelected: (_) =>
                        setState(() => _selectedCategory = null),
                  ),
                  const SizedBox(width: 8),
                  ...categories.map(
                    (cat) => Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: FilterChip(
                        label: Text(cat),
                        selected: _selectedCategory == cat,
                        onSelected: (_) =>
                            setState(() => _selectedCategory = cat),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          const Divider(height: 1),
          Expanded(
            child: visibleTasks.isEmpty
                ? const Center(child: Text('Немає задач'))
                : ListView.builder(
                    itemCount: visibleTasks.length,
                    itemBuilder: (context, index) {
                      final task = visibleTasks[index];
                      return Dismissible(
                        key: ValueKey(task.id),
                        background: Container(
                          color: Colors.red,
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: const Icon(Icons.delete, color: Colors.white),
                        ),
                        direction: DismissDirection.endToStart,
                        onDismissed: (_) => _onDeleteTask(task),
                        child: ListTile(
                          onTap: () => _onEditTask(task),
                          title: Text(
                            task.title,
                            style: task.isCompleted
                                ? const TextStyle(
                                    decoration: TextDecoration.lineThrough,
                                    color: Colors.grey,
                                  )
                                : null,
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (task.description.isNotEmpty)
                                Text(
                                  task.description,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              Row(
                                children: [
                                  Text(task.category),
                                  const SizedBox(width: 8),
                                  _PriorityBadge(priority: task.priority),
                                  const SizedBox(width: 8),
                                  Flexible(
                                    child: Wrap(
                                      spacing: 4,
                                      runSpacing: 0,
                                      children: task.tags
                                          .map(
                                            (tag) => Chip(
                                              label: Text(
                                                tag,
                                                style: const TextStyle(
                                                  fontSize: 10,
                                                ),
                                              ),
                                              visualDensity:
                                                  VisualDensity.compact,
                                              padding: EdgeInsets.zero,
                                            ),
                                          )
                                          .toList(),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          leading: Checkbox(
                            value: task.isCompleted,
                            onChanged: (v) => _onToggleCompleted(task, v),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _onAddTaskPressed,
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _PriorityBadge extends StatelessWidget {
  final TaskPriority priority;

  const _PriorityBadge({required this.priority});

  @override
  Widget build(BuildContext context) {
    Color color;
    String text;
    switch (priority) {
      case TaskPriority.low:
        color = Colors.green;
        text = 'Low';
        break;
      case TaskPriority.medium:
        color = Colors.orange;
        text = 'Med';
        break;
      case TaskPriority.high:
        color = Colors.red;
        text = 'High';
        break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(color: color, fontSize: 11),
      ),
    );
  }
}