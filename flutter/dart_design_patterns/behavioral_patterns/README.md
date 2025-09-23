
# Behavioral Patterns (GoF)

Behavioral patterns are concerned with **algorithms, responsibilities, and communication** between objects.  
They let you vary **how** a system behaves without changing its structure.

---

## Implemented here

- **Strategy** — define a family of algorithms, encapsulate each, and make them interchangeable.  
  _Demo:_ `ShippingCostStrategy` (`Standard`, `Express`, `PickupPoint`) calculates cost differently given the same `Shipment`.

---

## Why behavioral patterns matter

They:
- eliminate large `if/switch` statements by encapsulating behavior,
- allow **dynamic swapping** of logic (runtime or config),
- separate **what to do** from **how to do it**,
- improve testability (each behavior can be tested in isolation).

---

## How to run

Each subfolder contains:
- `README.md` — intent, applicability, domain context;
- `bin/<pattern>.dart` — tiny console demo:
```bash
  dart run bin/<pattern>.dart
````

or, if configured as executable:

```bash
dart run <pattern>
```

* `test/<pattern>_test.dart` — deterministic unit tests:

  ```bash
  dart test
  ```

---

## Planned additions (future work)

* **State** — model an object’s internal state and let it change behavior dynamically.
  *Example idea:* `OrderContext` that transitions from `Cart` → `Paid` → `Shipped` → `Delivered`.

* **Observer** — define a one-to-many dependency so that when one object changes state, dependents are notified automatically.
  *Example idea:* `EventBus` where `LoginFacade` publishes events (`login_success`, `logout`) and observers (`AuditLogger`, `TelemetryObserver`) react.

> Note: Other behavioral patterns (Command, Iterator, Mediator, etc.) could be added if time allows, but `Strategy`, `State`, and `Observer` cover the most common interview-ready cases.

