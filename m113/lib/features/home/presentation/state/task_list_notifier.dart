import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/error/failure.dart';
import '../../../auth/domain/entities/user.dart';
import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart';
import '../../domain/usecases/create_task_usecase.dart';
import '../../domain/usecases/delete_task_usecase.dart';
import '../../domain/usecases/get_tasks_usecase.dart';
import '../../domain/usecases/update_task_usecase.dart';
import 'task_list_state.dart';

class TaskListNotifier extends StateNotifier<TaskListState> {
  TaskListNotifier({
    required GetTasksUseCase getTasksUseCase,
    required CreateTaskUseCase createTaskUseCase,
    required UpdateTaskUseCase updateTaskUseCase,
    required DeleteTaskUseCase deleteTaskUseCase,
    required User user,
  })  : _getTasksUseCase = getTasksUseCase,
        _createTaskUseCase = createTaskUseCase,
        _updateTaskUseCase = updateTaskUseCase,
        _deleteTaskUseCase = deleteTaskUseCase,
        _user = user,
        super(const TaskListState.initial());

  final GetTasksUseCase _getTasksUseCase;
  final CreateTaskUseCase _createTaskUseCase;
  final UpdateTaskUseCase _updateTaskUseCase;
  final DeleteTaskUseCase _deleteTaskUseCase;
  final User _user;

  TaskFilter _filter = TaskFilter.all;
  String _searchTerm = '';

  Future<void> loadTasks() async {
    state = const TaskListState.loading();

    final isOffline = await _isOffline();

    final result = await _getTasksUseCase(
      userId: _user.id,
      filter: _filter,
      searchTerm: _searchTerm,
    );

    result.when(
      success: (List<Task> tasks) {
        final completedCount =
            tasks.where((Task t) => t.completed).length;
        final activeCount =
            tasks.where((Task t) => !t.completed).length;

        state = TaskListState.loaded(
          tasks: tasks,
          filter: _filter,
          searchTerm: _searchTerm,
          completedCount: completedCount,
          activeCount: activeCount,
          isOffline: isOffline,
        );
      },
      failure: (Failure failure) {
        state = TaskListState.error(_mapFailureToMessage(failure));
      },
    );
  }

  Future<void> refresh() => loadTasks();

  Future<void> createTask(String title) async {
    final task = Task(
      id: DateTime.now().millisecondsSinceEpoch,
      userId: _user.id,
      title: title,
      completed: false,
    );

    final result = await _createTaskUseCase(task);

    result.when(
      success: (Task created) {
        loadTasks();
      },
      failure: (Failure failure) {
        state = TaskListState.error(_mapFailureToMessage(failure));
      },
    );
  }

  Future<void> updateTask(Task task) async {
    final result = await _updateTaskUseCase(task);

    result.when(
      success: (_) => loadTasks(),
      failure: (Failure failure) {
        state = TaskListState.error(_mapFailureToMessage(failure));
      },
    );
  }

  Future<void> toggleTaskCompletion(Task task) async {
    await updateTask(task.copyWith(completed: !task.completed));
  }

  Future<void> deleteTask(int id) async {
    final result = await _deleteTaskUseCase(id);

    result.when(
      success: (_) => loadTasks(),
      failure: (Failure failure) {
        state = TaskListState.error(_mapFailureToMessage(failure));
      },
    );
  }

  void updateFilter(TaskFilter filter) {
    _filter = filter;
    loadTasks();
  }

  void updateSearchTerm(String term) {
    _searchTerm = term;
    loadTasks();
  }

  Future<bool> _isOffline() async {
    final result = await Connectivity().checkConnectivity();
    return !result.contains(ConnectivityResult.mobile) &&
        !result.contains(ConnectivityResult.wifi);
  }

  String _mapFailureToMessage(Failure failure) {
    return failure.when(
      network: (message) => message,
      server: (message) => message,
      cache: (message) => message,
      unauthorized: (message) => message,
      unknown: (message) => message,
    );
  }
}

