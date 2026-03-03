import 'dart:convert';

import 'package:hive_flutter/hive_flutter.dart';

import '../../domain/entities/task.dart';

abstract class TaskLocalDataSource {
  Future<void> cacheTasks(List<Task> tasks);

  Future<List<Task>> getCachedTasks();
}

class TaskLocalDataSourceImpl implements TaskLocalDataSource {
  static const String _tasksBoxName = 'tasks_box';
  static const String _tasksKey = 'tasks';

  @override
  Future<void> cacheTasks(List<Task> tasks) async {
    final box = await Hive.openBox<String>(_tasksBoxName);
    final serialized = jsonEncode(tasks.map((Task t) => t.toJson()).toList());
    await box.put(_tasksKey, serialized);
  }

  @override
  Future<List<Task>> getCachedTasks() async {
    final box = await Hive.openBox<String>(_tasksBoxName);
    final cached = box.get(_tasksKey);
    if (cached == null) {
      return <Task>[];
    }

    final List<dynamic> decoded = jsonDecode(cached) as List<dynamic>;
    return decoded
        .whereType<Map<String, dynamic>>()
        .map(Task.fromJson)
        .toList();
  }
}

