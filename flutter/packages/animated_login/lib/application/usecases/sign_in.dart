import 'package:animated_login/domain/common/result.dart';
import 'package:animated_login/domain/entities/email.dart';
import 'package:animated_login/domain/entities/password.dart';
import 'package:animated_login/domain/failures.dart';
import 'package:animated_login/domain/ports/auth_gateway.dart';

/// Boundary for the **Sign-In** use case (application layer).
///
/// Returns a functional [Result]:
/// - `Ok(({user, token}))` on success;
/// - `Err(ValidationFailure)` when raw inputs do not satisfy domain rules;
/// - `Err(AuthFailure)` when the backend rejects valid inputs (e.g. bad credentials).
abstract class SignIn {
  /// Attempts to authenticate a user given raw [email] and [password] strings.
  ///
  /// The implementation is responsible for converting raw input into
  /// domain Value Objects and delegating to the authentication gateway.
  Future<Result<SignInOk, Failure>> call({
    required String email,
    required String password,
  });
}

/// Default Sign-In implementation.
///
/// Responsibilities:
/// 1) Build and validate domain Value Objects ([Email], [Password]) from raw input;
/// 2) Delegate to the [AuthGateway];
/// 3) Adapt the gateway error to a [Failure] while passing through success.
class SignInUseCase implements SignIn {
  /// Authentication gateway used to perform the sign-in.
  final AuthGateway gateway;

  /// Creates a use case bound to the given [gateway].
  const SignInUseCase(this.gateway);

  /// Executes the sign-in flow:
  /// - Returns `Err(ValidationFailure)` if [email]/[password] are invalid;
  /// - Otherwise calls the gateway and returns either:
  ///   - `Ok(({user, token}))` on success,
  ///   - `Err(AuthFailure)` on backend rejection.
  @override
  Future<Result<SignInOk, Failure>> call({
    required String email,
    required String password,
  }) async {
    final e = Email.create(email);
    if (e.isErr) return Err<SignInOk, Failure>(e.unwrapErr());

    final p = Password.create(password);
    if (p.isErr) return Err<SignInOk, Failure>(p.unwrapErr());

    final emailVo = e.unwrap();
    final passwordVo = p.unwrap();

    final res = await gateway.signIn(email: emailVo, password: passwordVo);
    return res.mapErr<Failure>((err) => err);
  }
}
