// ADAPTER — read JSON files (legacy vs new) and adapt to a single domain model.
import 'dart:async';
import 'dart:convert';
import 'dart:io';

/// ===== Domain model =====
class Address {
  final String city;
  final String country;
  const Address({required this.city, required this.country});

  @override
  String toString() => '$city, $country';
}

class UserProfile {
  final String id;
  final String username;
  final String email;
  final List<String> roles;
  final Address address;
  final DateTime? lastLoginAt;

  const UserProfile({
    required this.id,
    required this.username,
    required this.email,
    required this.roles,
    required this.address,
    required this.lastLoginAt,
  });

  @override
  String toString() =>
      'UserProfile(id:$id, username:$username, email:$email, roles:$roles, '
      'address:$address, lastLoginAt:${lastLoginAt?.toIso8601String() ?? "-"})';
}

/// Stable interface the client depends on.
abstract class ProfileProvider {
  Future<UserProfile> getById(String id);
}

/// ===== File loaders (simulate NoSQL/HTTP by reading local JSON) =====

/// Utility to resolve the data directory next to this script.
Directory get _dataDir {
  final scriptFile = File(Platform.script.toFilePath());
  return Directory('${scriptFile.parent.parent.path}/data');
}

Future<Map<String, dynamic>?> _readJsonFile(String filename) async {
  final file = File('${_dataDir.path}/$filename');
  if (!await file.exists()) return null;
  final raw = await file.readAsString();
  return jsonDecode(raw) as Map<String, dynamic>;
}

/// Legacy file loader (flat JSON, snake_case, CSV roles, epoch date)
class LegacyFileSource {
  final String filename;
  LegacyFileSource(this.filename);

  Future<Map<String, dynamic>?> fetch() => _readJsonFile(filename);
}

/// New file loader (nested JSON, camelCase, roles array, ISO date)
class NewFileSource {
  final String filename;
  NewFileSource(this.filename);

  Future<Map<String, dynamic>?> fetch() => _readJsonFile(filename);
}

/// ===== Adapters (map source JSON -> UserProfile) =====

class LegacyProfileAdapter implements ProfileProvider {
  final LegacyFileSource source;
  LegacyProfileAdapter(this.source);

  @override
  Future<UserProfile> getById(String id) async {
    final json = await source.fetch();
    if (json == null || json['id'] != id) {
      throw StateError('Profile not found or mismatched id: $id');
    }

    final rolesCsv = (json['roles'] as String? ?? '').trim();
    final roles = rolesCsv.isEmpty
        ? <String>[]
        : rolesCsv.split(',').map((s) => s.trim()).where((s) => s.isNotEmpty).toList();

    final lastLoginEpoch = json['last_login'];
    final DateTime? lastLoginAt = switch (lastLoginEpoch) {
      int s => DateTime.fromMillisecondsSinceEpoch(s * 1000, isUtc: true),
      _ => null,
    };

    return UserProfile(
      id: json['id'] as String,
      username: json['username'] as String,
      email: json['email'] as String,
      roles: roles,
      address: Address(
        city: json['city'] as String,
        country: json['country'] as String,
      ),
      lastLoginAt: lastLoginAt,
    );
  }
}

class NewProfileAdapter implements ProfileProvider {
  final NewFileSource source;
  NewProfileAdapter(this.source);

  @override
  Future<UserProfile> getById(String id) async {
    final json = await source.fetch();
    if (json == null || json['id'] != id) {
      throw StateError('Profile not found or mismatched id: $id');
    }

    final account = (json['account'] as Map<String, dynamic>);
    final location = (json['location'] as Map<String, dynamic>);

    DateTime? lastLoginAt;
    final raw = json['lastLoginAt'];
    if (raw is String && raw.isNotEmpty) {
      lastLoginAt = DateTime.tryParse(raw)?.toUtc();
    }

    return UserProfile(
      id: json['id'] as String,
      username: account['name'] as String,
      email: account['email'] as String,
      roles: (account['roles'] as List).cast<String>(),
      address: Address(
        city: location['city'] as String,
        country: location['country'] as String,
      ),
      lastLoginAt: lastLoginAt,
    );
  }
}

/// ===== Client code =====

Future<void> demo(ProfileProvider provider, String id) async {
  final p = await provider.getById(id);
  print('${provider.runtimeType} -> $p');
}

Future<void> main() async {
  // Read and adapt both formats from local JSON files.
  final legacyProvider = LegacyProfileAdapter(LegacyFileSource('legacy_u1.json'));
  final newProvider = NewProfileAdapter(NewFileSource('new_u1.json'));

  await demo(legacyProvider, 'u1');
  await demo(newProvider, 'u1');
}
