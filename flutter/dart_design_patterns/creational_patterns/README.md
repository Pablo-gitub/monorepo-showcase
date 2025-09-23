# Creational Patterns (GoF)

This folder contains small, console-first demos of four core **creational** patterns:

- **Abstract Factory** — create **families** of related objects without exposing concrete classes.
- **Builder** — construct complex objects step-by-step with a fluent API and validations.
- **Factory Method** — let subclasses decide **which** concrete product to create.
- **Prototype** — create new objects by **cloning** existing instances (shallow vs deep).

## Why creational patterns matter
They separate **object creation** concerns from **object usage**, improving:
- configurability (swap implementations at runtime),
- testability (inject factories/builders, mock prototypes),
- readability (avoid telescoping constructors and scattered `new`/`switch`).

## How to run
Each pattern has its own folder with:
- `README.md` for the intent/applicability,
- `bin/<pattern>.dart` (console demo),
- `test/<pattern>_test.dart` (deterministic unit tests).

Example:
```bash
dart run bin/abstract_factory.dart
dart test test/abstract_factory_test.dart
