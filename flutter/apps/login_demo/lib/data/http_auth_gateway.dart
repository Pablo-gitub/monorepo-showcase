import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:animated_login/domain/common/result.dart';
import 'package:animated_login/domain/entities/email.dart';
import 'package:animated_login/domain/entities/password.dart';
import 'package:animated_login/domain/entities/user.dart';
import 'package:animated_login/domain/failures.dart';
import 'package:animated_login/domain/ports/auth_gateway.dart';

class HttpAuthGateway implements AuthGateway {
  final String baseUrl; // es: http://localhost:5271
  final http.Client _client;

  HttpAuthGateway({required this.baseUrl, http.Client? client})
    : _client = client ?? http.Client();

  @override
  Future<Result<SignInOk, AuthFailure>> signIn({
    required Email email,
    required Password password,
  }) async {
    final uri = Uri.parse('$baseUrl/auth/login');

    try {
      final res = await _client.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email.value, 'password': password.value}),
      );

      // 200 -> Ok
      if (res.statusCode == 200) {
        final map = jsonDecode(res.body) as Map<String, dynamic>;
        final username = (map['username'] as String?) ?? '';
        final token = (map['token'] as String?) ?? '';

        final user = User(
          id: 'unknown', // non fornito dall'API demo
          username: username,
          email: email.value, // richiesto dal tuo entity User
        );

        return Ok((
          user: user,
          token: token,
        )); // SignInOk = ({User user, String token})
      }

      // 400 -> validation server-side (ma il port restituisce AuthFailure)
      if (res.statusCode == 400) {
        final code = _parseErrorCode(
          res.body,
        ); // "invalid_email", "password_too_short", ...
        return Err(AuthFailure(code));
      }

      // 401 -> credenziali errate
      if (res.statusCode == 401) {
        return Err(const AuthFailure('invalid_credentials'));
      }

      // altri codici -> errore generico server
      return Err(AuthFailure('http_${res.statusCode}'));
    } catch (e) {
      // problemi di rete / parsing
      return Err(AuthFailure('network_error: $e'));
    }
  }

  @override
  Future<Result<void, AuthFailure>> signOut({required String token}) async {
    // La nostra API demo non espone signout: consideriamolo sempre Ok
    return const Ok(null);
  }

  String _parseErrorCode(String body) {
    try {
      final map = jsonDecode(body) as Map<String, dynamic>;
      final s = (map['error'] ?? map['message'] ?? '').toString();
      return s.isEmpty ? 'server_validation_error' : s;
    } catch (_) {
      return 'server_validation_error';
    }
  }
}
