import '../../../../core/error/failure.dart';
import '../../../../core/utils/result.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class RegisterUseCase {
  const RegisterUseCase({required AuthRepository repository})
      : _repository = repository;

  final AuthRepository _repository;

  Future<Result<User, Failure>> call({
    required String email,
    required String password,
  }) {
    return _repository.register(email: email, password: password);
  }
}

