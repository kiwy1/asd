import '../../../../core/error/failure.dart';
import '../../../../core/utils/result.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class GetSavedUserUseCase {
  const GetSavedUserUseCase({required AuthRepository repository})
      : _repository = repository;

  final AuthRepository _repository;

  Future<Result<User?, Failure>> call() {
    return _repository.getSavedUser();
  }
}

