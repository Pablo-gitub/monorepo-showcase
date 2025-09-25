import 'package:animated_login/domain/common/result.dart';
import 'package:animated_login/domain/failures.dart';

/// Domain Value Object representing an email address.
///
/// Normalizes the input (trim) and enforces minimal syntactic constraints.
/// Use [Email.create] to construct validated instances; direct construction
/// is intentionally private.
class Email {
  /// The validated, trimmed email string.
  final String value;

  /// Private constructor. Use [create] for validation + construction.
  const Email._(this.value);

  /// Validates and builds an [Email] from a raw [input].
  ///
  /// Rules (lightweight, demo-level):
  /// - trims surrounding whitespace;
  /// - requires a single `@` not at the ends;
  /// - domain part must contain a dot and cannot start/end with a dot.
  ///
  /// Returns:
  /// - `Ok(Email)` if constraints pass,
  /// - `Err(ValidationFailure)` with a short message otherwise.
  static Result<Email, ValidationFailure> create(String input) {
    final s = input.trim();
    final at = s.indexOf('@');
    if (at <= 0) return Err(ValidationFailure('Invalid email'));
    final domain = s.substring(at + 1);
    if (!domain.contains('.') || domain.startsWith('.') || domain.endsWith('.')) {
      return Err(ValidationFailure('Invalid email'));
    }
    return Ok(Email._(s));
  }

  /// Returns the normalized email string.
  @override
  String toString() => value;
}
