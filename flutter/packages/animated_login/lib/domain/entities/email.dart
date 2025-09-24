import 'package:animated_login/domain/common/result.dart';
import 'package:animated_login/domain/failures.dart';

/// Value object for email (domain).
class Email {
  final String value;
  const Email._(this.value);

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
  
  @override
  String toString() => value;
}