import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/injection_container.dart';
import '../../../auth/presentation/state/auth_providers.dart';
import '../../../auth/domain/entities/user.dart';
import '../../domain/entities/task.dart';
import '../../domain/usecases/create_task_usecase.dart';
import '../../domain/usecases/delete_task_usecase.dart';
import '../../domain/usecases/get_tasks_usecase.dart';
import '../../domain/usecases/update_task_usecase.dart';
import 'task_list_notifier.dart';
import 'task_list_state.dart';

final taskListNotifierProvider =
    StateNotifierProvider<TaskListNotifier, TaskListState>((ref) {
  final authState = ref.watch(authStateProvider);

  return authState.maybeWhen(
    authenticated: (user) => TaskListNotifier(
      getTasksUseCase: sl<GetTasksUseCase>(),
      createTaskUseCase: sl<CreateTaskUseCase>(),
      updateTaskUseCase: sl<UpdateTaskUseCase>(),
      deleteTaskUseCase: sl<DeleteTaskUseCase>(),
      user: user,
    )..loadTasks(),
    orElse: () => TaskListNotifier(
      getTasksUseCase: sl<GetTasksUseCase>(),
      createTaskUseCase: sl<CreateTaskUseCase>(),
      updateTaskUseCase: sl<UpdateTaskUseCase>(),
      deleteTaskUseCase: sl<DeleteTaskUseCase>(),
      user: const User(id: -1, email: '', token: null),
    ),
  );
});

final filteredTasksProvider = Provider<List<Task>>((ref) {
  final state = ref.watch(taskListNotifierProvider);
  return state.maybeWhen(
    loaded: (
      List<Task> tasks,
      _,
      __,
      ___,
      ____,
      _____,
    ) =>
        tasks,
    orElse: () => <Task>[],
  );
});
