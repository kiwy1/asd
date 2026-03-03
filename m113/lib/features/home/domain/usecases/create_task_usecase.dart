import '../../../../core/error/failure.dart';
import '../../../../core/utils/result.dart';
import '../entities/task.dart';
import '../repositories/task_repository.dart';

class CreateTaskUseCase {
  const CreateTaskUseCase({required TaskRepository repository})
      : _repository = repository;

  final TaskRepository _repository;

  Future<Result<Task, Failure>> call(Task task) {
    return _repository.createTask(task);
  }
}

