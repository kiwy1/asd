import 'package:uuid/uuid.dart';

enum TaskPriority { low, medium, high }

class Task {
  final String id;
  final String title;
  final String description;
  final bool isCompleted;
  final DateTime createdAt;
  final DateTime? completedAt;
  final String category;
  final TaskPriority priority; // 1-3: low/medium/high
  final List<String> tags;

  Task({
    String? id,
    required this.title,
    required this.description,
    required this.isCompleted,
    required this.createdAt,
    this.completedAt,
    required this.category,
    required this.priority,
    required this.tags,
  }) : id = id ?? const Uuid().v4();

  int get priorityNumber {
    switch (priority) {
      case TaskPriority.low:
        return 1;
      case TaskPriority.medium:
        return 2;
      case TaskPriority.high:
        return 3;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'isCompleted': isCompleted,
      'createdAt': createdAt.toIso8601String(),
      'completedAt': completedAt?.toIso8601String(),
      'category': category,
      'priority': priorityNumber,
      'tags': tags,
    };
  }

  factory Task.fromJson(Map<String, dynamic> json) {
    final priorityNum = (json['priority'] as int?) ?? 1;
    TaskPriority prio;
    switch (priorityNum) {
      case 1:
        prio = TaskPriority.low;
        break;
      case 2:
        prio = TaskPriority.medium;
        break;
      case 3:
      default:
        prio = TaskPriority.high;
    }

    return Task(
      id: json['id'] as String?,
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      isCompleted: json['isCompleted'] as bool? ?? false,
      createdAt: DateTime.parse(json['createdAt'] as String),
      completedAt: json['completedAt'] != null
          ? DateTime.parse(json['completedAt'] as String)
          : null,
      category: json['category'] as String? ?? '',
      priority: prio,
      tags: (json['tags'] as List<dynamic>? ?? []).cast<String>(),
    );
  }

  Task copyWith({
    String? id,
    String? title,
    String? description,
    bool? isCompleted,
    DateTime? createdAt,
    DateTime? completedAt,
    String? category,
    TaskPriority? priority,
    List<String>? tags,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt ?? this.completedAt,
      category: category ?? this.category,
      priority: priority ?? this.priority,
      tags: tags ?? this.tags,
    );
  }
}

