import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/get_saved_user_usecase.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import '../../domain/usecases/register_usecase.dart';
import 'auth_state.dart';

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier({
    required LoginUseCase loginUseCase,
    required RegisterUseCase registerUseCase,
    required GetSavedUserUseCase getSavedUserUseCase,
    required LogoutUseCase logoutUseCase,
  })  : _loginUseCase = loginUseCase,
        _registerUseCase = registerUseCase,
        _getSavedUserUseCase = getSavedUserUseCase,
        _logoutUseCase = logoutUseCase,
        super(const AuthState.initial());

  final LoginUseCase _loginUseCase;
  final RegisterUseCase _registerUseCase;
  final GetSavedUserUseCase _getSavedUserUseCase;
  final LogoutUseCase _logoutUseCase;

  Future<void> loadSavedUser() async {
    state = const AuthState.loading();

    final result = await _getSavedUserUseCase();

    result.when(
      success: (User? user) {
        if (user != null) {
          state = AuthState.authenticated(user);
        } else {
          state = const AuthState.initial();
        }
      },
      failure: (Failure failure) {
        state = const AuthState.initial();
      },
    );
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {
    state = const AuthState.loading();

    final result = await _loginUseCase(email: email, password: password);

    result.when(
      success: (User user) => state = AuthState.authenticated(user),
      failure: (Failure failure) =>
          state = AuthState.error(_mapFailureToMessage(failure)),
    );
  }

  Future<void> register({
    required String email,
    required String password,
  }) async {
    state = const AuthState.loading();

    final result = await _registerUseCase(email: email, password: password);

    result.when(
      success: (User user) => state = AuthState.authenticated(user),
      failure: (Failure failure) =>
          state = AuthState.error(_mapFailureToMessage(failure)),
    );
  }

  Future<void> logout() async {
    await _logoutUseCase();
    state = const AuthState.initial();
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

