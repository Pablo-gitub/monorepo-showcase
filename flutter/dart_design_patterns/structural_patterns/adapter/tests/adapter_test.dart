import 'package:test/test.dart';
import '../bin/adapter.dart' as demo;

void main() {
  group('Adapter — ProfileProvider (file-based)', () {
    test('LegacyProfileAdapter maps CSV roles and epoch date', () async {
      final provider = demo.LegacyProfileAdapter(
        demo.LegacyFileSource('legacy_u1.json'),
      );
      final p = await provider.getById('u1');

      expect(p.id, 'u1');
      expect(p.username, 'paolo');
      expect(p.email, 'paolo@example.com');
      expect(p.roles, ['user', 'admin']);
      expect(p.address.city, 'Rome');
      expect(p.address.country, 'IT');
      // 1716489600 -> 2024-05-23T00:00:00Z
      expect(p.lastLoginAt?.toIso8601String(), '2024-05-23T00:00:00.000Z');
    });

    test('NewProfileAdapter maps nested account/location and ISO date', () async {
      final provider = demo.NewProfileAdapter(
        demo.NewFileSource('new_u1.json'),
      );
      final p = await provider.getById('u1');

      expect(p.id, 'u1');
      expect(p.username, 'paolo');
      expect(p.email, 'paolo@example.com');
      expect(p.roles, ['user', 'admin']);
      expect(p.address.toString(), 'Rome, IT');
      expect(p.lastLoginAt?.toIso8601String(), '2024-05-23T00:00:00.000Z');
    });

    test('Both adapters normalize to the same domain object', () async {
      final legacy = await demo.LegacyProfileAdapter(
        demo.LegacyFileSource('legacy_u1.json'),
      ).getById('u1');

      final modern = await demo.NewProfileAdapter(
        demo.NewFileSource('new_u1.json'),
      ).getById('u1');

      expect(legacy.username, modern.username);
      expect(legacy.email, modern.email);
      expect(legacy.roles, modern.roles);
      expect(legacy.address.city, modern.address.city);
      expect(legacy.address.country, modern.address.country);
      expect(
        legacy.lastLoginAt?.toIso8601String(),
        modern.lastLoginAt?.toIso8601String(),
      );
    });

    test('Mismatched id throws StateError', () async {
      final provider = demo.LegacyProfileAdapter(
        demo.LegacyFileSource('legacy_u1.json'),
      );
      expect(
        () => provider.getById('u2'),
        throwsA(isA<StateError>()),
      );
    });
  });
}