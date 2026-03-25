sealed class Result<T, E> {
  const Result();
}

final class Success<T, E> extends Result<T, E> {
  const Success({required this.data});

  final T data;
}

final class Error<T, E> extends Result<T, E> {
  const Error(this.error);

  final E error;
}
