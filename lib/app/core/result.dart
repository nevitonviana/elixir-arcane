sealed class Result<T> {}

class Unit {}

class Success<T> extends Result<T> {
  Success(this.value);
  final T value;
}

class Failure<T> extends Result<T> {
  Failure(this.error, [this.value]);
  final Exception error;
  final Object? value;
}

Result<Unit> successOfUnit() => Success(Unit());
