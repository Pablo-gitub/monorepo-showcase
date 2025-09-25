import 'package:flutter/foundation.dart';
import 'package:animated_login/application/usecases/sign_in.dart';
import 'package:animated_login/application/usecases/sign_out.dart';
import 'package:animated_login/domain/common/result.dart';
import 'package:animated_login/domain/failures.dart';

/// Immutable UI state for the login box.
/// The view renders solely based on this state (MVVM: view is blind).
class LoginBoxState {
  final String email;
  final String password;
  final bool obscured;
  final bool isSubmitting;
  final String? errorMessage;
  final String? successUsername;

  /// Creates a new state. Defaults represent an empty, idle form.
  const LoginBoxState({
    this.email = '',
    this.password = '',
    this.obscured = true,
    this.isSubmitting = false,
    this.errorMessage,
    this.successUsername,
  });

  /// Returns a new state copying existing fields and overriding selected ones.
  /// Pass `null` to [errorMessage] or [successUsername] to clear them.
  LoginBoxState copyWith({
    String? email,
    String? password,
    bool? obscured,
    bool? isSubmitting,
    String? errorMessage,
    String? successUsername,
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

/// ViewModel for the login box (MVVM).
/// Owns the reactive [LoginBoxState], coordinates use cases,
/// and exposes intent methods consumed by the view.
class LoginBoxViewModel {
  final SignIn _signIn;
  final SignOut _signOut;

  /// Creates the ViewModel with required use cases.
  /// [initialEmail] allows pre-filling the email input.
  LoginBoxViewModel({
    required SignIn signIn,
    required SignOut signOut,
    String initialEmail = '',
  })  : _signIn = signIn,
        _signOut = signOut,
        _state = ValueNotifier<LoginBoxState>(
          LoginBoxState(email: initialEmail),
        );

  /// Read-only listenable for the view to subscribe to state changes.
  ValueListenable<LoginBoxState> get listenable => _state;

  /// Snapshot of the current state.
  LoginBoxState get state => _state.value;

  final ValueNotifier<LoginBoxState> _state;

  /// Updates the email input and clears prior outcome messages.
  void setEmail(String value) {
    _state.value = _state.value.copyWith(email: value, errorMessage: null, successUsername: null);
  }

  /// Updates the password input and clears prior outcome messages.
  void setPassword(String value) {
    _state.value = _state.value.copyWith(password: value, errorMessage: null, successUsername: null);
  }

  /// Toggles password obscuring.
  void toggleObscured() {
    _state.value = _state.value.copyWith(obscured: !_state.value.obscured);
  }

  /// Submits the current credentials through [SignIn].
  /// Re-entrant calls while submitting are ignored.
  /// On success: sets [successUsername]. On failure: sets [errorMessage].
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

  /// Delegates sign-out to the [SignOut] use case.
  Future<void> signOut({required String token}) async {
    await _signOut(token: token);
  }

  /// Disposes internal resources. Call from the hosting widget.
  void dispose() => _state.dispose();

  /// Maps a domain [Failure] to a concise user-facing message.
  String _messageFor(Failure f) {
    return f.message.isNotEmpty ? f.message : f.runtimeType.toString();
  }
}
