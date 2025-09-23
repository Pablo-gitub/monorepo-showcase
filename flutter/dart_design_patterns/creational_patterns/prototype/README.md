# Prototype (Creational)

**Intent.** Create new objects by copying existing ones (prototypes), avoiding costly or complex re-construction.

## Applicability
Use **Prototype** when:
- object creation is expensive or involves many configuration steps;
- you need new instances that start from an existing **state template**;
- you want to decide at runtime which "prototype" to copy.

## Why it helps
- Reduces construction complexity and cost.
- Makes it easy to spawn variations by cloning and tweaking.
- Useful in editors, form templates, and configuration duplication.

**Trade-offs.**
- You must define how to **clone** (shallow vs deep).
- Deep copies require care for nested/collection fields.

## Example (inventory)
We clone an `InventoryItemProto` (name/weight/size/attributes).
- `shallowClone()` shares the `attributes` map (mutations affect both).
- `deepClone()` copies the map (mutations are isolated).
