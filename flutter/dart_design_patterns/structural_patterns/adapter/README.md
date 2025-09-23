# Adapter (Structural)

**Intent.** Convert the interface of a class into another interface clients expect.
Adapter lets classes work together that couldn't otherwise because of incompatible interfaces.

---

## Applicability (GoF)
Use **Adapter** when:
- you need to integrate a **legacy/third-party API** with your **domain model**;
- interfaces are **incompatible** (naming, nesting, formats, types);
- you want to **minimize impact** on client code by exposing a stable interface.

---

## Example (profiles from NoSQL-like backends)

We simulate two data sources with different JSON shapes:

- **Legacy** (flat, `snake_case`, roles as comma-separated string, epoch seconds for dates)
- **New** (nested, `camelCase`, roles as array, ISO-8601 timestamps)

Both are adapted to a **single domain model**:

```dart
class UserProfile {
  final String id, username, email;
  final List<String> roles;
  final Address address;        // nested value object
  final DateTime? lastLoginAt;  // normalized timestamp
}
```

Client code depends only on:

```dart
abstract class ProfileProvider {
  Future<UserProfile> getById(String id);
}
```

**Adapters:**
- `LegacyProfileAdapter` maps legacy JSON → `UserProfile`
- `NewProfileAdapter` maps new JSON → `UserProfile`
