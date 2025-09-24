sealed class Result<T, E> {
  const Result();
  bool get isOk => this is Ok<T, E>;
  bool get isErr => this is Err<T, E>;

  T unwrap() => (this as Ok<T, E>).value;
  E unwrapErr() => (this as Err<T, E>).error;

  Result<U, E> map<U>(U Function(T) f) =>
      this is Ok<T, E> ? Ok<U, E>(f((this as Ok<T, E>).value)) : Err<U, E>((this as Err<T, E>).error);

  Result<T, F> mapErr<F>(F Function(E) f) =>
      this is Err<T, E> ? Err<T, F>(f((this as Err<T, E>).error)) : Ok<T, F>((this as Ok<T, E>).value);
}

class Ok<T, E> extends Result<T, E> {
  final T value;
  const Ok(this.value);
}

class Err<T, E> extends Result<T, E> {
  final E error;
  const Err(this.error);
}
