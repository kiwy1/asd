import '../../../../core/error/failure.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasources/task_local_data_source.dart';
import '../datasources/task_remote_data_source.dart';

class TaskRepositoryImpl implements TaskRepository {
  TaskRepositoryImpl({
    required TaskRemoteDataSource remoteDataSource,
    required TaskLocalDataSource localDataSource,
  })  : _remoteDataSource = remoteDataSource,
        _localDataSource = localDataSource;

  final TaskRemoteDataSource _remoteDataSource;
  final TaskLocalDataSource _localDataSource;

  @override
  Future<Result<List<Task>, Failure>> getTasks({
    required int userId,
    TaskFilter filter = TaskFilter.all,
    String? searchTerm,
  }) async {
    try {
      final tasks = await _remoteDataSource.getTasks(userId: userId);
      await _localDataSource.cacheTasks(tasks);

      final filtered = _applyFilter(tasks, filter, searchTerm);
      return Result.success(filtered);
    } on Failure catch (failure) {
      final cached = await _localDataSource.getCachedTasks();
      if (cached.isNotEmpty) {
        final filtered = _applyFilter(cached, filter, searchTerm);
        return Result.success(filtered);
      }
      return Result.failure(failure);
    } catch (_) {
      final cached = await _localDataSource.getCachedTasks();
      if (cached.isNotEmpty) {
        final filtered = _applyFilter(cached, filter, searchTerm);
        return Result.success(filtered);
      }
      return const Result.failure(
        Failure.unknown('Failed to load tasks'),
      );
    }
  }

  List<Task> _applyFilter(
    List<Task> tasks,
    TaskFilter filter,
    String? searchTerm,
  ) {
    Iterable<Task> filtered = tasks;

    switch (filter) {
      case TaskFilter.active:
        filtered = filtered.where((Task t) => !t.completed);
      case TaskFilter.completed:
        filtered = filtered.where((Task t) => t.completed);
      case TaskFilter.all:
        break;
    }

    if (searchTerm != null && searchTerm.isNotEmpty) {
      final lower = searchTerm.toLowerCase();
      filtered = filtered.where(
        (Task t) => t.title.toLowerCase().contains(lower),
      );
    }

    return filtered.toList();
  }

  @override
  Future<Result<Task, Failure>> createTask(Task task) async {
    try {
      final created = await _remoteDataSource.createTask(task);
      final current = await _localDataSource.getCachedTasks();
      await _localDataSource.cacheTasks(<Task>[...current, created]);
      return Result.success(created);
    } on Failure catch (failure) {
      return Result.failure(failure);
    } catch (_) {
      return const Result.failure(
        Failure.unknown('Failed to create task'),
      );
    }
  }

  @override
  Future<Result<Task, Failure>> updateTask(Task task) async {
    try {
      final updated = await _remoteDataSource.updateTask(task);
      final current = await _localDataSource.getCachedTasks();
      final updatedList = current
          .map((Task t) => t.id == updated.id ? updated : t)
          .toList(growable: false);
      await _localDataSource.cacheTasks(updatedList);
      return Result.success(updated);
    } on Failure catch (failure) {
      return Result.failure(failure);
    } catch (_) {
      return const Result.failure(
        Failure.unknown('Failed to update task'),
      );
    }
  }

  @override
  Future<Result<void, Failure>> deleteTask(int id) async {
    try {
      await _remoteDataSource.deleteTask(id);
      final current = await _localDataSource.getCachedTasks();
      final updated =
          current.where((Task t) => t.id != id).toList(growable: false);
      await _localDataSource.cacheTasks(updated);
      return const Result.success(null);
    } on Failure catch (failure) {
      return Result.failure(failure);
    } catch (_) {
      return const Result.failure(
        Failure.unknown('Failed to delete task'),
      );
    }
  }
}

