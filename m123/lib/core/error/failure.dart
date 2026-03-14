import 'package:equatable/equatable.dart';

sealed class Failure extends Equatable {
  const Failure({this.message, this.code});

  final String? message;
  final String? code;

  @override
  List<Object?> get props => [message, code];
}

final class ServerFailure extends Failure {
  const ServerFailure({super.message, super.code});
}

final class NetworkFailure extends Failure {
  const NetworkFailure({super.message});
}

final class CacheFailure extends Failure {
  const CacheFailure({super.message});
}

final class UnknownFailure extends Failure {
  const UnknownFailure({super.message});
}
