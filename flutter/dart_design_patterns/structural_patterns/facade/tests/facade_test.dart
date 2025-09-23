import 'package:test/test.dart';
import '../bin/facade.dart' as demo;

void main() {
  demo.SimpleLoginFacade makeFacade() => demo.SimpleLoginFacade(
        validator: demo.InputValidator(),
        api: demo.AuthApiClient(),
        storage: demo.TokenStorage(),
        session: demo.UserSession(),
        logger: demo.AuditLogger(),
      );

  test('invalid input returns invalidInput without authenticating', () async {
    final f = makeFacade();
    final res = await f.signIn('not-an-email', '', ip: '1.1.1.1');
    expect(res.status, demo.LoginStatus.invalidInput);
    expect(f.isAuthenticated, isFalse);
  });

  test('invalid credentials return invalidCredentials and no session', () async {
    final f = makeFacade();
    final res = await f.signIn('paolo@example.com', 'nope', ip: '1.1.1.1');
    expect(res.status, demo.LoginStatus.invalidCredentials);
    expect(f.isAuthenticated, isFalse);
  });

  test('success authenticates and sets current user', () async {
    final f = makeFacade();
    final res = await f.signIn('paolo@example.com', 'password123', ip: '1.1.1.1');
    expect(res.status, demo.LoginStatus.success);
    expect(f.isAuthenticated, isTrue);
    expect(f.currentUser, 'paolo');
  });

  test('signOut clears session and storage', () async {
    final f = makeFacade();
    await f.signIn('paolo@example.com', 'password123', ip: '1.1.1.1');
    expect(f.isAuthenticated, isTrue);

    await f.signOut();
    expect(f.isAuthenticated, isFalse);
    expect(f.currentUser, isNull);
  });

  test('LoginController surfaces errors and success', () async {
    final f = makeFacade();
    final c = demo.LoginController(f);

    c
      ..email = 'paolo@example.com'
      ..password = 'wrong';
    final ok1 = await c.submit(ip: '2.2.2.2');
    expect(ok1, isFalse);
    expect(c.lastError, isNotNull);

    c
      ..email = 'paolo@example.com'
      ..password = 'password123';
    final ok2 = await c.submit(ip: '2.2.2.2');
    expect(ok2, isTrue);
    expect(c.lastError, isNull);
  });
}
