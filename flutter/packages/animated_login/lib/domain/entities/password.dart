import 'package:animated_login/domain/common/result.dart';
import 'package:animated_login/domain/failures.dart';

/// Domain Value Object representing a password.
///
/// Enforces minimal invariants at creation time and exposes the raw value only
/// through the `value` field once validated. Use [Password.create] to build
/// instances; direct construction is intentionally private.
class Password {
  /// The validated password string (trimmed).
  final String value;

  /// Private constructor. Use [create] to obtain an instance.
  const Password._(this.value);

  /// Validates and builds a [Password] from a raw [input].
  ///
  /// Rules (demo-level):
  /// - trims surrounding whitespace;
  /// - requires length ≥ 6;
  ///
  /// Returns:
  /// - `Ok(Password)` if valid,
  /// - `Err(ValidationFailure)` with a short message otherwise.
  static Result<Password, ValidationFailure> create(String input) {
    final s = input.trim();
    if (s.length < 6) return Err(ValidationFailure('Password too short'));
    return Ok(Password._(s));
  }

  /// Obfuscated representation to avoid leaking secret values in logs.
  @override
  String toString() => '***';
}
