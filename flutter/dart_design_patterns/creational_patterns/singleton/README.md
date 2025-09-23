# Singleton (Creational)

**Intent.** Ensure a class has **only one instance**, and provide a global access point to it.

---

## Applicability 

Use **Singleton** when:
- exactly **one** instance must coordinate actions across the system (e.g., config, logging, analytics);
- you need a **global access point** with controlled lifecycle.

---

## Why it helps
- Centralizes shared state/configuration.
- Avoids passing the same dependency everywhere.

**Trade-offs.**
- Can **hide global state** → harder to test and reason about.
- Tends to create **coupling**; prefer **Dependency Injection** when possible.
- Across isolates/processes, "singleton" is not truly global.

---

## Minimal structure
```
Singleton
├─ private constructor
├─ static private instance
└─ factory returns the single instance
```

---

## Example (AppConfig)
We expose a single configurable `AppConfig` with `baseUrl` and a small
key-value store for feature flags. All callers get **the same** instance.
