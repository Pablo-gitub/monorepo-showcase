import 'package:animated_login/domain/common/result.dart';
import 'package:animated_login/domain/entities/email.dart';
import 'package:animated_login/domain/entities/password.dart';
import 'package:animated_login/domain/failures.dart';
import 'package:animated_login/domain/ports/auth_gateway.dart';

/// Use case boundary for SignIn (application layer).
/// Returns:
///   - Ok(({user, token})) on success
///   - Err(ValidationFailure) if inputs are invalid
///   - Err(AuthFailure) if backend rejects credentials
abstract class SignIn {
  Future<Result<SignInOk, Failure>> call({
    required String email,
    required String password,
  });
}

/// Default implementation: converts raw inputs to Value Objects (VO),
/// validates them, then delegates to the AuthGateway.
class SignInUseCase implements SignIn {
  final AuthGateway gateway;
  const SignInUseCase(this.gateway);

  @override
  Future<Result<SignInOk, Failure>> call({
    required String email,
    required String password,
  }) async {
    // 1) Validate & build VO (Domain rules)
    final e = Email.create(email);
    if (e.isErr) return Err<SignInOk, Failure>(e.unwrapErr());

    final p = Password.create(password);
    if (p.isErr) return Err<SignInOk, Failure>(p.unwrapErr());

    final emailVo = e.unwrap();
    final passwordVo = p.unwrap();

    // 2) Delegate to gateway (may return Ok or Err(AuthFailure))
    final res = await gateway.signIn(email: emailVo, password: passwordVo);

    // 3) Map AuthFailure (already a Failure) or pass Ok through
    return res.mapErr<Failure>((e) => e);
  }
}
