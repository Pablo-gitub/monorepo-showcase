# Structural Patterns

This folder contains small, console-first demos of key **structural** patterns:

- **Adapter** — convert an incompatible interface into one the client expects.  
  _Demo:_ normalize two different JSON shapes (legacy vs. new NoSQL) into a single `UserProfile` domain model via `ProfileProvider`.

- **Facade** — provide a simple, unified API over multiple subsystems.  
  _Demo:_ `LoginFacade` orchestrates input validation, auth API, token storage, audit logging, and the `UserSession` singleton. A `LoginController` models how a Flutter page would bind to it.

## Why structural patterns matter
They help you **compose** systems by:
- isolating **integration details** (e.g., adapters around third-party APIs),
- exposing **clean entry points** (facades) to complex flows,
- keeping clients **decoupled** from implementation churn.

## Layout & How to run
Each pattern subfolder contains:
- `README.md` — intent, applicability, and the domain context;
- `bin/<pattern>.dart` — tiny console demo you can run with:
```bash
  dart run bin/<pattern>.dart
````

or, when provided:

```bash
dart run <pattern>
```

* `test/<pattern>_test.dart` — deterministic unit tests:

  ```bash
  dart test
  ```

> All examples are **UI-agnostic** but designed to be **UI-ready** (e.g., the Facade matches a future Flutter login screen).

---

## Future additions (nice-to-have)

* **Decorator (optional)** — add behavior at runtime without subclassing.
  *Example idea:* compute `ShipmentCost` from a base strategy and “wrap” it with `InsuranceDecorator`, `ExpressDecorator`, `FragileDecorator`, etc.

* **Composite (optional)** — treat individual objects and compositions uniformly.
  *Example idea:* a cart or bundle where a `CartNode` can be a single `CartItem` or a `Bundle` (tree), each exposing `totalPrice() / totalWeight()`.

* And other more...