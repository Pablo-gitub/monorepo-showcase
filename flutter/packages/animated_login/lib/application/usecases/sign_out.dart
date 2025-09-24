/// Use case boundary for SignOut (domain-level).
abstract class SignOut {
  Future<void> call({required String token});
}

class SignOutUseCase implements SignOut {
  const SignOutUseCase();

  @override
  Future<void> call({required String token}) {
    // Implementation to be added later (TDD).
    throw UnimplementedError();
  }
}