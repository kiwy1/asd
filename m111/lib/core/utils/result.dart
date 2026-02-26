sealed class Result<T, E> {
  const Result();

  R when<R>({
    required R Function(T data) success,
    required R Function(E error) failure,
  });
}

final class Success<T, E> extends Result<T, E> {
  const Success(this.data);

  final T data;

  @override
  R when<R>({
    required R Function(T data) success,
    required R Function(E error) failure,
  }) =>
      success(data);
}

final class FailureResult<T, E> extends Result<T, E> {
  const FailureResult(this.error);

  final E error;

  @override
  R when<R>({
    required R Function(T data) success,
    required R Function(E error) failure,
  }) =>
      failure(error);
}
