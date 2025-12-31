sealed class Result<T> {
  const Result();

  R when<R>({
    required R Function(T value) success,
    required R Function(Exception exception) failure,
  }) {
    return switch (this) {
      Success(:final value) => success(value),
      Failure(:final exception) => failure(exception),
    };
  }
}

final class Success<T> extends Result<T> {
  const Success(this.value);
  final T value;
}

final class Failure<T> extends Result<T> {
  const Failure(this.exception);
  final Exception exception;
}

final class Unit {
  const Unit();
}

Result<Unit> successOfUnit() => const Success(Unit());
