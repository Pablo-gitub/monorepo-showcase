import 'package:animated_login/domain/common/result.dart';
import 'package:animated_login/domain/failures.dart';
import 'package:animated_login/domain/ports/auth_gateway.dart';

/// Boundary for the Sign-Out use case.
///
/// Application layer contract that logs a user out given a [token].
/// Returns a functional [Result]:
/// - `Ok<void>` on success,
/// - `Err<Failure>` on domain/auth failure.
abstract class SignOut {
  /// Executes sign-out for the provided [token].
  Future<Result<void, Failure>> call({required String token});
}

/// Default Sign-Out implementation that delegates to an [AuthGateway].
///
/// It adapts the gateway's `Result<void, AuthFailure>` into the wider
/// `Result<void, Failure>` expected by callers, preserving the original
/// failure payload when present.
class SignOutUseCase implements SignOut {
  /// Authentication gateway used to perform the operation.
  final AuthGateway gateway;

  /// Creates a use case bound to the given [gateway].
  const SignOutUseCase(this.gateway);

  /// Invokes the underlying [AuthGateway.signOut] and maps the result:
  /// - on `Ok`, returns `Ok<void>`,
  /// - on `Err(AuthFailure)`, returns `Err(Failure)` with the same error.
  @override
  Future<Result<void, Failure>> call({required String token}) async {
    final res = await gateway.signOut(token: token);
    // Adapt AuthFailure -> Failure (compatible hierarchy)
    return switch (res) {
      Ok<void, AuthFailure> _ => const Ok(null),
      Err<void, AuthFailure> err => Err<void, Failure>(err.error),
    };
  }
}
