// FACADE — console demo (login flow for a future animated login screen).
// All code is UI-agnostic; a Flutter page can bind to LoginController.

import 'dart:async';

/// ===== Domain/Result types =====

enum LoginStatus { success, invalidInput, invalidCredentials, networkError }

class LoginResult {
  final LoginStatus status;
  final String? message;
  const LoginResult(this.status, {this.message});

  @override
  String toString() => 'LoginResult(status:$status, message:${message ?? "-"})';
}

/// ===== Subsystems =====

class InputValidator {
  bool isValidEmail(String email) =>
      email.contains('@') && email.split('@').last.contains('.');
  bool isValidPassword(String password) => password.trim().isNotEmpty;
}

/// Fake HTTP client / SDK that “authenticates” known credentials.
class AuthApiClient {
  // Whitelist of known credentials → (username, token)
  static final Map<String, (String username, String token)> _users = {
    'paolo@example.com:password123': ('paolo', 'tk_paolo_abc'),
    'alice@example.com:verysecret': ('alice', 'tk_alice_xyz'),
  };

  Future<(String username, String token)> login(String email, String password) async {
    await Future<void>.delayed(const Duration(milliseconds: 20)); // simulate latency
    final key = '$email:$password';
    final tuple = _users[key];
    if (tuple == null) {
      throw AuthException('Invalid credentials');
    }
    return tuple;
  }
}

class AuthException implements Exception {
  final String message;
  AuthException(this.message);
  @override
  String toString() => 'AuthException($message)';
}

/// In-memory secure storage (simulates Keychain/SecureStorage).
class TokenStorage {
  String? _token;
  Future<void> save(String token) async {
    _token = token;
  }

  Future<String?> read() async => _token;

  Future<void> clear() async {
    _token = null;
  }
}

/// Singleton session/profile (per isolate).
class UserSession {
  UserSession._internal();

  static UserSession? _instance;
  factory UserSession() => _instance ??= UserSession._internal();

  String? username;
  String? ipAddress;
  String? authToken;
  DateTime? lastLoginAt;

  bool get isAuthenticated => username != null && authToken != null;

  void login({
    required String username,
    required String ipAddress,
    required String authToken,
    DateTime? at,
  }) {
    this.username = username;
    this.ipAddress = ipAddress;
    this.authToken = authToken;
    lastLoginAt = at ?? DateTime.now().toUtc();
  }

  void logout() {
    username = null;
    ipAddress = null;
    authToken = null;
    lastLoginAt = null;
  }

  @override
  String toString() =>
      'UserSession(username:$username, ip:$ipAddress, token:${authToken != null ? "***" : "-"}, at:${lastLoginAt?.toIso8601String() ?? "-"})';
}

/// Collects audit events (e.g., login_success/failure/logout).
class AuditLogger {
  final List<String> events = [];
  void log(String event) {
    events.add(event);
    // Also print for the console demo
    // print('[audit] $event');
  }
}

/// ===== Facade API =====

abstract class LoginFacade {
  Future<LoginResult> signIn(String email, String password, {required String ip});
  Future<void> signOut();

  bool get isAuthenticated;
  String? get currentUser;
}

/// Concrete facade that orchestrates all subsystems.
class SimpleLoginFacade implements LoginFacade {
  final InputValidator validator;
  final AuthApiClient api;
  final TokenStorage storage;
  final UserSession session;
  final AuditLogger logger;

  SimpleLoginFacade({
    required this.validator,
    required this.api,
    required this.storage,
    required this.session,
    required this.logger,
  });

  @override
  bool get isAuthenticated => session.isAuthenticated;

  @override
  String? get currentUser => session.username;

  @override
  Future<LoginResult> signIn(String email, String password, {required String ip}) async {
    // 1) Validate input
    if (!validator.isValidEmail(email) || !validator.isValidPassword(password)) {
      logger.log('login_failure:invalid_input:$email');
      return const LoginResult(LoginStatus.invalidInput, message: 'Invalid email or password format');
    }

    // 2) Call API
    try {
      final (username, token) = await api.login(email, password);

      // 3) Store token
      await storage.save(token);

      // 4) Update session
      session.login(username: username, ipAddress: ip, authToken: token);

      // 5) Audit
      logger.log('login_success:$username');

      return const LoginResult(LoginStatus.success);
    } on AuthException catch (e) {
      logger.log('login_failure:invalid_credentials:$email');
      return LoginResult(LoginStatus.invalidCredentials, message: e.message);
    } catch (_) {
      logger.log('login_failure:network_error:$email');
      return const LoginResult(LoginStatus.networkError, message: 'Network error');
    }
  }

  @override
  Future<void> signOut() async {
    await storage.clear();
    final user = session.username ?? '-';
    session.logout();
    logger.log('logout:$user');
  }
}

/// ===== Controller (UI-facing: bind this to a Flutter page later) =====

class LoginController {
  final LoginFacade facade;

  String email = '';
  String password = '';
  String? lastError;

  LoginController(this.facade);

  Future<bool> submit({required String ip}) async {
    final result = await facade.signIn(email, password, ip: ip);
    switch (result.status) {
      case LoginStatus.success:
        lastError = null;
        return true;
      case LoginStatus.invalidInput:
      case LoginStatus.invalidCredentials:
      case LoginStatus.networkError:
        lastError = result.message ?? result.status.toString();
        return false;
    }
  }

  Future<void> logout() => facade.signOut();
}

/// ===== Demo (console) =====

Future<void> main() async {
  final facade = SimpleLoginFacade(
    validator: InputValidator(),
    api: AuthApiClient(),
    storage: TokenStorage(),
    session: UserSession(),
    logger: AuditLogger(),
  );

  final controller = LoginController(facade);

  // Attempt #1: bad email
  controller
    ..email = 'paolo'
    ..password = 'password123';
  final ok1 = await controller.submit(ip: '192.168.1.2');
  print('Try 1 -> ok=$ok1, error=${controller.lastError}, session=${facade.isAuthenticated}');

  // Attempt #2: wrong password
  controller
    ..email = 'paolo@example.com'
    ..password = 'wrong';
  final ok2 = await controller.submit(ip: '192.168.1.2');
  print('Try 2 -> ok=$ok2, error=${controller.lastError}, session=${facade.isAuthenticated}');

  // Attempt #3: success
  controller
    ..email = 'paolo@example.com'
    ..password = 'password123';
  final ok3 = await controller.submit(ip: '192.168.1.2');
  print('Try 3 -> ok=$ok3, user=${facade.currentUser}, session=${facade.isAuthenticated}');

  // Sign out
  await controller.logout();
  print('After logout -> session=${facade.isAuthenticated}');
}
