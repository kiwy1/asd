import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart';

part 'task_list_state.freezed.dart';

@freezed
class TaskListState with _$TaskListState {
  const factory TaskListState.initial() = _Initial;

  const factory TaskListState.loading() = _Loading;

  const factory TaskListState.loaded({
    required List<Task> tasks,
    required TaskFilter filter,
    required String searchTerm,
    required int completedCount,
    required int activeCount,
    required bool isOffline,
  }) = _Loaded;

  const factory TaskListState.error(String message) = _Error;
}

