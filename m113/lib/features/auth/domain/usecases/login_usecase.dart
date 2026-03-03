import '../../../../core/error/failure.dart';
import '../../../../core/utils/result.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class LoginUseCase {
  const LoginUseCase({required AuthRepository repository})
      : _repository = repository;

  final AuthRepository _repository;

  Future<Result<User, Failure>> call({
    required String email,
    required String password,
  }) {
    return _repository.login(email: email, password: password);
  }
}

