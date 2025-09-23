// SINGLETON — console demo (User session/profile)

/// A simple user session/profile singleton.
/// Ensures there's only one active session object across the app (per isolate).
class UserSession {
  // 1) Private constructor
  UserSession._internal();

  // 2) Static private instance (lazily created)
  static UserSession? _instance;

  // 3) Public factory returns the same instance every time
  factory UserSession() => _instance ??= UserSession._internal();

  // --- Session/Profile data ---
  String? username;
  String? ipAddress;
  String? authToken;
  DateTime? lastLoginAt;

  bool get isAuthenticated => authToken != null && username != null;

  /// Log the user in by setting core fields.
  void login({
    required String username,
    required String ipAddress,
    required String authToken,
    DateTime? at,
  }) {
    this.username = username;
    this.ipAddress = ipAddress;
    this.authToken = authToken;
    lastLoginAt = at ?? DateTime.now();
  }

  /// Update only network-related info (e.g., IP after reconnect).
  void updateNetwork({required String ipAddress}) {
    this.ipAddress = ipAddress;
  }

  /// Clear session (user logged out).
  void logout() {
    username = null;
    ipAddress = null;
    authToken = null;
    lastLoginAt = null;
  }

  @override
  String toString() => 'UserSession('
      'username:$username, ip:$ipAddress, token:${authToken != null ? "***" : "-"}, '
      'lastLoginAt:${lastLoginAt?.toIso8601String() ?? "-"}'
      ')';
}

void main() {
  // First access: creates the singleton
  final a = UserSession();
  a.login(username: 'paolo', ipAddress: '192.168.1.22', authToken: 'abc123');
  print('A: $a');
  // Second access: returns the *same* instance
  final b = UserSession();
  b.updateNetwork(ipAddress: '10.0.0.7'); // updates the same object

  print('A: $a');
  print('B: $b');
  print('identical(A,B) -> ${identical(a, b)}'); // true

  // Logout from one reference affects the other
  b.logout();
  print('After logout — A: $a');
}
