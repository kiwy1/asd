import '../../../../core/error/failure.dart';
import '../../../../core/utils/result.dart';
import '../repositories/task_repository.dart';

class DeleteTaskUseCase {
  const DeleteTaskUseCase({required TaskRepository repository})
      : _repository = repository;

  final TaskRepository _repository;

  Future<Result<void, Failure>> call(int id) {
    return _repository.deleteTask(id);
  }
}

