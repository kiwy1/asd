import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/injection_container.dart';
import '../../domain/usecases/get_saved_user_usecase.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import '../../domain/usecases/register_usecase.dart';
import 'auth_notifier.dart';
import 'auth_state.dart';

final authNotifierProvider =
    StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final notifier = AuthNotifier(
    loginUseCase: sl<LoginUseCase>(),
    registerUseCase: sl<RegisterUseCase>(),
    getSavedUserUseCase: sl<GetSavedUserUseCase>(),
    logoutUseCase: sl<LogoutUseCase>(),
  );

  notifier.loadSavedUser();
  return notifier;
});

final authStateProvider = Provider<AuthState>(
  (ref) => ref.watch(authNotifierProvider),
);

