/// Base type for domain-level failures (business/validation/auth).
/// 
/// These errors model *domain semantics* and are independent of transport
/// concerns (HTTP, sockets, etc.). Use subclasses to express specific kinds
/// of domain failures. The [message] is a short, user-facing or log-friendly
/// description that higher layers can map to UI or telemetry.
sealed class Failure {
  /// Human-readable, short description of the failure cause.
  final String message;

  /// Creates a new domain failure with the given [message].
  const Failure(this.message);
}

/// Failure raised when input or state violates domain validation rules.
///
/// Typical sources:
/// - malformed email/password,
/// - out-of-range values,
/// - missing required fields, etc.
class ValidationFailure extends Failure {
  /// Constructs a validation failure with a short [message] (e.g. "Invalid email").
  const ValidationFailure(super.message);
}

/// Failure raised by authentication/authorization use cases.
///
/// Typical sources:
/// - bad credentials,
/// - expired/invalid tokens,
/// - forbidden operation for current principal, etc.
class AuthFailure extends Failure {
  /// Constructs an authentication/authorization failure with a short [message]
  /// (e.g. "invalid_credentials").
  const AuthFailure(super.message);
}
