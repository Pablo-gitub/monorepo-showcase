import 'package:animated_login/domain/common/result.dart';
import 'package:animated_login/domain/failures.dart';
import 'package:animated_login/domain/ports/auth_gateway.dart';

abstract class SignOut {
  Future<Result<void, Failure>> call({required String token});
}

class SignOutUseCase implements SignOut {
  final AuthGateway gateway;
  const SignOutUseCase(this.gateway);

  @override
  Future<Result<void, Failure>> call({required String token}) async {
    final res = await gateway.signOut(token: token);
    // Adatta AuthFailure -> Failure (sono compatibili)
    return switch (res) {
      Ok<void, AuthFailure> _ => const Ok(null),
      Err<void, AuthFailure> err => Err<void, Failure>(err.error),
    };
  }
}
