/// Functional-style result type that represents either success (`Ok`) or
/// failure (`Err`). Parameterized by a success type [T] and an error type [E].
///
/// Use it to make error handling explicit without throwing exceptions in
/// domain/application layers.
sealed class Result<T, E> {
  /// Creates a new result. Prefer using [Ok] or [Err].
  const Result();

  /// `true` when this is an [Ok].
  bool get isOk => this is Ok<T, E>;

  /// `true` when this is an [Err].
  bool get isErr => this is Err<T, E>;

  /// Extracts the success value from an [Ok], otherwise throws.
  T unwrap() => (this as Ok<T, E>).value;

  /// Extracts the error from an [Err], otherwise throws.
  E unwrapErr() => (this as Err<T, E>).error;

  /// Maps the success value from [T] to [U], leaving the error type [E] intact.
  /// If this is an [Err], it is returned unchanged (with the same error).
  Result<U, E> map<U>(U Function(T) f) =>
      this is Ok<T, E> ? Ok<U, E>(f((this as Ok<T, E>).value)) : Err<U, E>((this as Err<T, E>).error);

  /// Maps the error value from [E] to [F], leaving the success type [T] intact.
  /// If this is an [Ok], it is returned unchanged (with the same value).
  Result<T, F> mapErr<F>(F Function(E) f) =>
      this is Err<T, E> ? Err<T, F>(f((this as Err<T, E>).error)) : Ok<T, F>((this as Ok<T, F>).value);
}

/// Success branch of [Result], carrying a value of type [T].
class Ok<T, E> extends Result<T, E> {
  /// Successful value.
  final T value;

  /// Constructs a successful [Result] with the given [value].
  const Ok(this.value);
}

/// Failure branch of [Result], carrying an error of type [E].
class Err<T, E> extends Result<T, E> {
  /// Error payload describing the failure.
  final E error;

  /// Constructs a failed [Result] with the given [error].
  const Err(this.error);
}
