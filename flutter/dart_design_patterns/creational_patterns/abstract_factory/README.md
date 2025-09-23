# Abstract Factory (Creational)

**Intent.** Provide an interface for creating families of related or dependent objects **without** specifying their concrete classes.

---

## Applicability (GoF)

Use **Abstract Factory** when:

- a system should be independent of **how** its products are created, composed, and represented;  
- a system should be configured with **one of multiple families** of products;  
- a family of **related** product objects is designed to be used **together**, and you need to enforce this constraint;  
- you want to provide a **class library** of products and expose **only their interfaces**, not implementations.

---

## Why it helps

- Centralizes object creation for a **whole family** → consistent combinations.  
- Enables **easy swapping** of product families (e.g., A vs B) at configuration time.  
- Improves **testability** (inject a factory), and supports **Open/Closed** for adding new families.

**Trade-offs.**
- More classes/abstractions (factories + products).  
- Adding a **new product type** inside all families requires touching each factory.

---

## Minimal structure
```
AbstractFactory
├─ createProductX(): AbstractProductX
└─ createProductY(): AbstractProductY

ConcreteFactoryA            
├─ createProductX → ProductAX    
└─ createProductY → ProductAY    

ConcreteFactoryB
├─ createProductX → ProductBX
└─ createProductY → ProductBY
```

## Practical example (domain: inventory & packaging)

**Families:**
- `Hardgoods`: generic items (gadget, tool, accessory) with a `type` field.
- `Apparel`: clothing with `color` and `size`.

**Abstract interfaces:**
- `InventoryItem` → `weightKg`, `size` (3D dimensions), `describe()`
- `Packaging` → `label()`
- `InventoryFactory` → `createItem()`, `createPackaging()`

**Concrete families**
- `HardgoodItem(type, weight, size)` + `BoxPackaging(size)`
- `ApparelItem(color, sizeLabel, weight, size)` + `BagPackaging(sizeLabel)`

**Benefits shown by the example**
- Switching from `HardgoodsFactory` to `ApparelFactory` changes **both** item and packaging in a **consistent** way.  
- The client code depends on **interfaces** only; creation logic is **hidden** behind the factory.