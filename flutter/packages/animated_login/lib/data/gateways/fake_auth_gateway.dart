import 'package:animated_login/domain/common/result.dart';
import 'package:animated_login/domain/entities/email.dart';
import 'package:animated_login/domain/entities/password.dart';
import 'package:animated_login/domain/entities/user.dart';
import 'package:animated_login/domain/failures.dart';
import 'package:animated_login/domain/ports/auth_gateway.dart';

/// In-memory fake implementation for tests/demos.
class FakeAuthGateway implements AuthGateway {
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

  final Duration _latency;
  final Map<String, ({String userId, String username, String password, String email})> _users;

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
    // opaque token for demo
    final token = 'tk_${record.username}_demo';
    return Ok((user: user, token: token));
  }

  @override
  Future<Result<void, AuthFailure>> signOut({required String token}) async {
    await Future<void>.delayed(const Duration(milliseconds: 10));
    // Always succeeds in the fake impl.
    return const Ok(null);
  }
}