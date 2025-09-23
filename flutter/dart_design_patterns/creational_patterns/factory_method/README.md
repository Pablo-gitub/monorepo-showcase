# Factory Method (Creational)

**Intent.** Define an interface for creating an object, but let subclasses decide **which** class to instantiate.
Factory Method lets a class defer instantiation to subclasses.

---

## Applicability

Use **Factory Method** when:
- a class cannot anticipate the class of objects it must create;
- subclasses should decide which concrete product to create;
- you want to localize the knowledge of which helper/subclass is the "right one".

---

## Why it helps

- Removes `if/switch` creation logic from client code.
- Encapsulates object creation behind a stable method (`createProduct`).
- Easier to test/mock (override factory in tests).

**Trade-offs.**
- Introduces a parallel class hierarchy (creators vs. products).
- For many products, consider Abstract Factory (families) or a registry.

---

## Minimal structure

```
Creator
├─ createProduct(): Product // factory method
└─ operation(): void // uses Product
ConcreteCreatorA/ConcreteCreatorB override createProduct()
Product (interface)
└─ ConcreteProductA / ConcreteProductB
```

---

## Example (inventory)

We build a single `InventoryItem`, but the **subclass** of `Creator` decides
**which concrete item** to create:

- `HardgoodsCreator` → creates `HardgoodItem`
- `ApparelCreator` → creates `ApparelItem`

The client calls `Creator.operation()` and gets the right item without knowing its class.
