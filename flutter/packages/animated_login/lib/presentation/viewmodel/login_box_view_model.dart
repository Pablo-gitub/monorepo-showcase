import 'package:flutter/foundation.dart';
import 'package:animated_login/application/usecases/sign_in.dart';
import 'package:animated_login/application/usecases/sign_out.dart';
import 'package:animated_login/domain/common/result.dart';
import 'package:animated_login/domain/failures.dart';

/// UI state for the login box (fully consumed by the View).
class LoginBoxState {
  final String email;
  final String password;
  final bool obscured;
  final bool isSubmitting;
  final String? errorMessage;
  final String? successUsername;

  const LoginBoxState({
    this.email = '',
    this.password = '',
    this.obscured = true,
    this.isSubmitting = false,
    this.errorMessage,
    this.successUsername,
  });

  LoginBoxState copyWith({
    String? email,
    String? password,
    bool? obscured,
    bool? isSubmitting,
    String? errorMessage,        // pass null to clear
    String? successUsername,     // pass null to clear
  }) {
    return LoginBoxState(
      email: email ?? this.email,
      password: password ?? this.password,
      obscured: obscured ?? this.obscured,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      errorMessage: errorMessage,
      successUsername: successUsername,
    );
  }
}

/// ViewModel: owns the state and talks to use cases.
/// The View is blind: it only reads [listenable] and calls these methods.
class LoginBoxViewModel {
  final SignIn _signIn;
  final SignOut _signOut;

  LoginBoxViewModel({
    required SignIn signIn,
    required SignOut signOut,
    String initialEmail = '',
  })  : _signIn = signIn,
        _signOut = signOut,
        _state = ValueNotifier<LoginBoxState>(
          LoginBoxState(email: initialEmail),
        );

  final ValueNotifier<LoginBoxState> _state;
  ValueListenable<LoginBoxState> get listenable => _state;
  LoginBoxState get state => _state.value;

  void setEmail(String value) {
    _state.value = _state.value.copyWith(email: value, errorMessage: null, successUsername: null);
  }

  void setPassword(String value) {
    _state.value = _state.value.copyWith(password: value, errorMessage: null, successUsername: null);
  }

  void toggleObscured() {
    _state.value = _state.value.copyWith(obscured: !_state.value.obscured);
  }

  Future<void> submit() async {
    final s = _state.value;
    if (s.isSubmitting) return;

    _state.value = s.copyWith(isSubmitting: true, errorMessage: null, successUsername: null);

    final res = await _signIn(email: s.email, password: s.password);

    switch (res) {
      case Ok(:final value):
        _state.value = _state.value.copyWith(
          isSubmitting: false,
          successUsername: value.user.username,
          errorMessage: null,
        );
      case Err(:final error):
        _state.value = _state.value.copyWith(
          isSubmitting: false,
          errorMessage: _messageFor(error),
          successUsername: null,
        );
    }
  }

  Future<void> signOut({required String token}) async {
    await _signOut(token: token);
  }

  void dispose() => _state.dispose();

  String _messageFor(Failure f) {
    // Minimal mapping; can be localized later
    return f.message.isNotEmpty ? f.message : f.runtimeType.toString();
  }
}
