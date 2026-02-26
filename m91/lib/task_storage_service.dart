import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'task.dart';

enum TaskSortBy { createdDate, priority }

class TaskStorageService {
  static const _tasksKey = 'tasks';

  Future<List<Task>> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_tasksKey);
    if (jsonString == null || jsonString.isEmpty) return [];

    final List<dynamic> list = jsonDecode(jsonString) as List<dynamic>;
    return list
        .map((e) => Task.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveTasks(List<Task> tasks) async {
    final prefs = await SharedPreferences.getInstance();
    final list = tasks.map((t) => t.toJson()).toList();
    final jsonString = jsonEncode(list);
    await prefs.setString(_tasksKey, jsonString);
  }

  Future<List<Task>> addTask(Task task) async {
    final tasks = await loadTasks();
    tasks.add(task);
    await saveTasks(tasks);
    return tasks;
  }

  Future<List<Task>> updateTask(Task updated) async {
    final tasks = await loadTasks();
    final index = tasks.indexWhere((t) => t.id == updated.id);
    if (index != -1) {
      tasks[index] = updated;
      await saveTasks(tasks);
    }
    return tasks;
  }

  Future<List<Task>> deleteTask(String id) async {
    final tasks = await loadTasks();
    tasks.removeWhere((t) => t.id == id);
    await saveTasks(tasks);
    return tasks;
  }

  Future<List<Task>> deleteCompleted() async {
    final tasks = await loadTasks();
    tasks.removeWhere((t) => t.isCompleted);
    await saveTasks(tasks);
    return tasks;
  }

  List<Task> filterAndSort(
    List<Task> tasks, {
    String? category,
    bool? isCompleted,
    TaskSortBy sortBy = TaskSortBy.createdDate,
    bool ascending = true,
  }) {
    var result = tasks;

    if (category != null && category.isNotEmpty) {
      result = result.where((t) => t.category == category).toList();
    }

    if (isCompleted != null) {
      result = result.where((t) => t.isCompleted == isCompleted).toList();
    }

    result.sort((a, b) {
      int cmp;
      switch (sortBy) {
        case TaskSortBy.createdDate:
          cmp = a.createdAt.compareTo(b.createdAt);
          break;
        case TaskSortBy.priority:
          cmp = a.priorityNumber.compareTo(b.priorityNumber);
          break;
      }
      return ascending ? cmp : -cmp;
    });

    return result;
  }
}

