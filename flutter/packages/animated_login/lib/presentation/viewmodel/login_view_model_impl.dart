import 'dart:async';

import 'package:animated_login/application/usecases/sign_in.dart';
import 'package:animated_login/application/usecases/sign_out.dart';
import 'package:animated_login/domain/common/result.dart';
import 'package:animated_login/domain/failures.dart';
import 'package:flutter/foundation.dart';

import 'animated_login_viewmodel.dart';

/// Concrete implementation backed by a ValueNotifier.
/// The View can rebuild by listening to [listenable].
class LoginViewModelImpl implements LoginViewModel {
  LoginViewModelImpl({
    required SignIn signIn,
    required SignOut signOut,
    String initialEmail = '',
  })  : _signIn = signIn,
        _signOut = signOut,
        _state = ValueNotifier<LoginState>(LoginIdle(email: initialEmail));

  final SignIn _signIn;
  final SignOut _signOut;

  final ValueNotifier<LoginState> _state;
  ValueListenable<LoginState> get listenable => _state;

  // ---- LoginViewModel API ----

  @override
  LoginState get state => _state.value;

  @override
  void setEmail(String value) {
    final s = _state.value;
    if (s is LoginIdle) {
      _state.value = LoginIdle(email: value, password: s.password, obscured: s.obscured);
    }
  }

  @override
  void setPassword(String value) {
    final s = _state.value;
    if (s is LoginIdle) {
      _state.value = LoginIdle(email: s.email, password: value, obscured: s.obscured);
    }
  }

  @override
  void toggleObscure() {
    final s = _state.value;
    if (s is LoginIdle) {
      _state.value = LoginIdle(email: s.email, password: s.password, obscured: !s.obscured);
    }
  }

  @override
  Future<void> submit() async {
    final s = _state.value;
    if (s is! LoginIdle) return;

    final email = s.email;
    final password = s.password;

    _state.value = const LoginSubmitting();

    final res = await _signIn(email: email, password: password);
    switch (res) {
      case Ok(:final value):
        _state.value = LoginSuccess(value.user.username);
      case Err(:final error):
        _state.value = LoginError(_messageFor(error));
    }
  }

  String _messageFor(Failure f) {
    // Minimal mapping; you can improve/localize later.
    return f.message.isNotEmpty ? f.message : f.runtimeType.toString();
  }

  Future<void> signOut({required String token}) async {
    await _signOut(token: token);
  }

  @override
  void dispose() {
    _state.dispose();
  }
}
