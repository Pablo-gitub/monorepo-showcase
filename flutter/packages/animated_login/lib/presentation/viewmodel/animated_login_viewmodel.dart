/// ViewModel contract + UI states for the Animated Login view.
/// (No implementation here yet — just the interface & states.)

abstract class LoginState {
  const LoginState();
}

class LoginIdle extends LoginState {
  final String email;
  final String password;
  final bool obscured;
  const LoginIdle({this.email = '', this.password = '', this.obscured = true});
}

class LoginSubmitting extends LoginState {
  const LoginSubmitting();
}

class LoginSuccess extends LoginState {
  final String username;
  const LoginSuccess(this.username);
}

class LoginError extends LoginState {
  final String message;
  const LoginError(this.message);
}

abstract class LoginViewModel {
  /// Current state exposed to the View (e.g., via ValueListenable in the impl).
  LoginState get state;

  void setEmail(String value);
  void setPassword(String value);
  void toggleObscure();

  /// Triggers the sign-in flow.
  Future<void> submit();

  void dispose();
}
