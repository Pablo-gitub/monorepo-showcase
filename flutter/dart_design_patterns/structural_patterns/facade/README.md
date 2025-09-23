# Facade (Structural) — Login Flow

**Intent.** Provide a simple, unified API (the *facade*) to a set of subsystems involved in user login,
so the UI deals with **one** object instead of handling HTTP/auth/session/token/logging separately.

## Subsystems
- `AuthApiClient` — fakes an HTTP login, returns `{token, username}`.
- `UserSession` — singleton holding profile/token/IP.
- `TokenStorage` — in-memory cache (simulates secure storage).
- `AuditLogger` — collects events (for analytics/audits).
- `InputValidator` — simple email/password checks.

## Facade API (UI-facing)
```dart
abstract class LoginFacade {
  Future<LoginResult> signIn(String email, String password, {required String ip});
  Future<void> signOut();

  bool get isAuthenticated;
  String? get currentUser;
}
```
**Why this helps a UI (Flutter-ready)**
- The page/animation binds to a single `LoginController` that depends on the `LoginFacade`.
- Easy to swap subsystems (e.g., .NET backend or Firebase) without changing the UI layer.
- Deterministic unit tests.