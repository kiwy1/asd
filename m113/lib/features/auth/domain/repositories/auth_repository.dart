import '../../../../core/error/failure.dart';
import '../../../../core/utils/result.dart';
import '../entities/user.dart';

abstract class AuthRepository {
  Future<Result<User, Failure>> login({
    required String email,
    required String password,
  });

  Future<Result<User, Failure>> register({
    required String email,
    required String password,
  });

  Future<Result<User?, Failure>> getSavedUser();

  Future<void> logout();
}

