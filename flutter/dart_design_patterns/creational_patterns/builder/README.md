
# Builder (Creational)

**Intent.** Separate the construction of a complex object from its representation, so that the same construction process can create different representations.

---

## Applicability

Use **Builder** when:
- an object has **many optional parameters** or combinations that would lead to telescoping constructors;
- you want a **fluent API** to configure an object step by step (readability);
- you need to **validate** or **normalize** values at build time;
- you want the final object to be **immutable** and easy to test.

---

## Why it helps

- Avoids long constructors and unclear positional arguments.  
- Makes intent explicit (e.g., `withInsured(true).withPriority('Express')`).  
- Centralizes **validation** and **defaults** in `build()`.

**Trade-offs.**
- A bit more boilerplate (a builder class).  
- If you add new fields, you may add new `withX()` methods.

---

## Minimal structure

```

Director (optional)
Builder
├─ withX(value): this
├─ withY(value): this
└─ build(): Product

Product (immutable)

````

> In small demos we often skip the **Director** and let the client call the builder directly.

---

## Practical example (inventory & shipping)

We build a `Shipment`:
- **required**: `itemName`, `weightKg`, `size`
- **optional**: `destination`, `insured`, `fragile`, `priority`, `notes`

**Fluent usage**
```dart
final shipment = ShipmentBuilder(itemName: 'Phone', weightKg: 0.4, size: Size3D(20,10,5))
  .withDestination('Rome IT')
  .withPriority('Express')
  .withInsured(true)
  .build();
````

**Validation ideas**

* `weightKg > 0`, `size` dims > 0
* if `priority == 'Express'` then maybe `insured` defaults to `true` (example)
* normalize strings (trim, uppercase codes)

**Testing**

* Assert the fields of the built object, and that invalid inputs throw.

---

## What this folder contains

* `bin/main.dart`: a tiny console demo (two shipments, different options).
* `test/builder_test.dart`: unit tests with expected values.
