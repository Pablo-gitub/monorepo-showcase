import 'package:animated_login/domain/common/result.dart';
import 'package:animated_login/domain/entities/email.dart';
import 'package:animated_login/domain/entities/password.dart';
import 'package:animated_login/domain/entities/user.dart';
import 'package:animated_login/domain/failures.dart';
import 'package:animated_login/domain/ports/auth_gateway.dart';

/// In-memory `AuthGateway` implementation intended for tests and demos.
///
/// Simulates a small user store keyed by email and an artificial network
/// latency. Useful to drive UI and application logic without a real backend.
class FakeAuthGateway implements AuthGateway {
  /// Creates a fake gateway.
  ///
  /// - [latency]: artificial delay injected into calls to mimic network time.
  /// - [users]: optional initial user map; defaults to two demo accounts.
  FakeAuthGateway({
    Duration latency = const Duration(milliseconds: 50),
    Map<String, ({String userId, String username, String password, String email})>? users,
  })  : _latency = latency,
        _users = users ??
            {
              'paolo@example.com': (
                userId: 'u1',
                username: 'paolo',
                password: 'password123',
                email: 'paolo@example.com',
              ),
              'alice@example.com': (
                userId: 'u2',
                username: 'alice',
                password: 'verysecret',
                email: 'alice@example.com',
              ),
            };

  /// Artificial delay used to simulate network latency.
  final Duration _latency;

  /// In-memory user records, keyed by email.
  final Map<String, ({String userId, String username, String password, String email})> _users;

  /// Attempts sign-in against the in-memory store.
  ///
  /// Returns:
  /// - `Ok(({user, token}))` when the email exists and the password matches;
  /// - `Err(AuthFailure('invalid_credentials'))` otherwise.
  @override
  Future<Result<SignInOk, AuthFailure>> signIn({
    required Email email,
    required Password password,
  }) async {
    await Future<void>.delayed(_latency);

    final record = _users[email.value];
    if (record == null || record.password != password.value) {
      return Err(AuthFailure('invalid_credentials'));
    }

    final user = User(id: record.userId, username: record.username, email: record.email);
    // Opaque demo token; do not rely on its shape.
    final token = 'tk_${record.username}_demo';
    return Ok((user: user, token: token));
  }

  /// Simulates a sign-out operation.
  ///
  /// Always succeeds in this fake implementation.
  @override
  Future<Result<void, AuthFailure>> signOut({required String token}) async {
    await Future<void>.delayed(const Duration(milliseconds: 10));
    return const Ok(null);
  }
}
