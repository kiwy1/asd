import '../../../../core/error/failure.dart';
import '../../../../core/utils/result.dart';
import '../entities/task.dart';

enum TaskFilter {
  all,
  active,
  completed,
}

abstract class TaskRepository {
  Future<Result<List<Task>, Failure>> getTasks({
    required int userId,
    TaskFilter filter,
    String? searchTerm,
  });

  Future<Result<Task, Failure>> createTask(Task task);

  Future<Result<Task, Failure>> updateTask(Task task);

  Future<Result<void, Failure>> deleteTask(int id);
}

