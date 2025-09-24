import 'package:animated_login/domain/common/result.dart';
import 'package:animated_login/domain/entities/email.dart';
import 'package:animated_login/domain/entities/password.dart';
import 'package:animated_login/domain/entities/user.dart';
import 'package:animated_login/domain/failures.dart';

/// Successful sign-in payload (domain, no transport concerns).
typedef SignInOk = ({User user, String token});

/// Authentication gateway (domain port).
/// Implementations live in the data/infra layer.
abstract class AuthGateway {
  /// Attempts a sign-in using validated value objects.
  /// Returns Ok(({user, token})) on success, or Err(AuthFailure) on error.
  Future<Result<SignInOk, AuthFailure>> signIn({
    required Email email,
    required Password password,
  });

  /// Optional explicit sign-out. Returns Ok(void) on success or Err(AuthFailure).
  Future<Result<void, AuthFailure>> signOut({required String token});
}