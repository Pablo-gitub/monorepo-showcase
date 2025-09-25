import 'package:test/test.dart';
import '../bin/singleton.dart' as demo;

void main() {
  test('factory returns the same session instance', () {
    final a = demo.UserSession();
    final b = demo.UserSession();
    expect(identical(a, b), isTrue);
  });

  test('login sets profile fields and isAuthenticated becomes true', () {
    final s = demo.UserSession();
    s.login(username: 'alice', ipAddress: '127.0.0.1', authToken: 'token-1', at: DateTime.utc(2025, 1, 1));

    expect(s.username, 'alice');
    expect(s.ipAddress, '127.0.0.1');
    expect(s.authToken, 'token-1');
    expect(s.isAuthenticated, isTrue);
    expect(s.lastLoginAt, isNotNull);
  });

  test('network update changes IP only', () {
    final s = demo.UserSession();
    s.login(username: 'bob', ipAddress: '1.1.1.1', authToken: 't2');
    s.updateNetwork(ipAddress: '8.8.8.8');

    expect(s.username, 'bob');
    expect(s.ipAddress, '8.8.8.8');
    expect(s.authToken, 't2');
  });

  test('logout clears the session', () {
    final s = demo.UserSession();
    s.login(username: 'carol', ipAddress: '9.9.9.9', authToken: 't3');
    s.logout();

    expect(s.username, isNull);
    expect(s.ipAddress, isNull);
    expect(s.authToken, isNull);
    expect(s.isAuthenticated, isFalse);
  });
}
