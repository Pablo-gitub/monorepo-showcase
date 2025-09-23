# Behavioral Patterns 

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
