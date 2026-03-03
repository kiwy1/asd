import '../../../../core/error/failure.dart';
import '../../../../core/utils/result.dart';
import '../entities/task.dart';
import '../repositories/task_repository.dart';

class GetTasksUseCase {
  const GetTasksUseCase({required TaskRepository repository})
      : _repository = repository;

  final TaskRepository _repository;

  Future<Result<List<Task>, Failure>> call({
    required int userId,
    TaskFilter filter = TaskFilter.all,
    String? searchTerm,
  }) {
    return _repository.getTasks(
      userId: userId,
      filter: filter,
      searchTerm: searchTerm,
    );
  }
}

