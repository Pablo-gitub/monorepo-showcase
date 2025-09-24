import 'package:animated_login/domain/common/result.dart';
import 'package:animated_login/domain/failures.dart';

/// Value object for password (domain).
class Password {
  final String value;
  const Password._(this.value);

  static Result<Password, ValidationFailure> create(String input) {
    final s = input.trim();
    if (s.length < 6) return Err(ValidationFailure('Password too short'));
    return Ok(Password._(s));
  }

  @override
  String toString() => '***';
}
