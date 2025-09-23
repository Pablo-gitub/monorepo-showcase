# Design Patterns in Dart/Flutter

**Design Patterns** are *proven, reusable solutions* to common problems in software design.  
They don’t provide final code, but **templates** describing how classes and objects can be organized to solve recurring challenges while keeping systems flexible and maintainable.

---

## Why use design patterns?

- Encourage **clean, consistent architecture** across projects.  
- Promote **separation of concerns** (creation, structure, behavior).  
- Improve **readability** and team communication ("this is a Strategy pattern" is more expressive than long explanations).  
- Facilitate **reuse** and easier **testing** of code.  
- Prepare you to recognize and discuss solutions in **interviews** and **real-world projects**.

---

## Categories 

Design patterns are usually grouped into three categories:

### 1. Creational Patterns  
Deal with **object creation** mechanisms.  
They abstract away the instantiation logic, making it easier to switch implementations or enforce consistency.

- **Examples implemented here:** Abstract Factory, Builder, Factory Method, Prototype, Singleton.

### 2. Structural Patterns  
Deal with the **composition of classes and objects**.  
They focus on how to assemble components to form larger structures while keeping them flexible and decoupled.

- **Examples implemented here:** Adapter, Facade.  
- **Future additions:** Decorator, Composite.

### 3. Behavioral Patterns  
Deal with **algorithms and the assignment of responsibilities** between objects.  
They define how objects communicate, how logic varies, and how workflows are managed.

- **Examples implemented here:** Strategy.  
- **Future additions:** State, Observer.

---

## How this repository is organized

Each pattern has its own subfolder containing:
- `README.md` → intent, applicability, domain example.  
- `bin/<pattern>.dart` → console demo code (UI-agnostic, easy to run).  
- `test/<pattern>_test.dart` → deterministic unit tests.

Run a demo:
```bash
dart run bin/<pattern>.dart
