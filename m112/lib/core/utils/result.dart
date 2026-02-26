import '../error/failures.dart';

sealed class Result<T> {
  const Result();
}

final class Success<T> extends Result<T> {
  const Success(this.value);
  final T value;
}

final class Error<T> extends Result<T> {
  const Error(this.failure);
  final Failure failure;
}

extension ResultX<T> on Result<T> {
  T? get valueOrNull => switch (this) {
        Success(:final value) => value,
        Error() => null,
      };

  Failure? get failureOrNull => switch (this) {
        Success() => null,
        Error(:final failure) => failure,
      };

  bool get isSuccess => this is Success<T>;
  bool get isError => this is Error<T>;

  R fold<R>(R Function(T value) onSuccess, R Function(Failure failure) onError) {
    return switch (this) {
      Success(:final value) => onSuccess(value),
      Error(:final failure) => onError(failure),
    };
  }
}
