# Monorepo with Melos

This repository uses **[Melos](https://melos.invertase.dev/)** to manage multiple Dart & Flutter packages in a single workspace.  
It standardizes setup, scripting, analysis, testing, and example app execution.

## Why a monorepo?

- **Shared conventions & scripts**: one place for analyze/test/format tasks.  
- **Discoverability**: all packages and examples live together.  
- **Refactoring speed**: easy cross-package changes (APIs, naming, structure).  
- **Consistency**: same CI/CD pipeline for every package.

> This workspace also contains a `.NET` project (outside of Melos’ scope). Melos only manages **Dart/Flutter** packages.

## Layout

```

monorepo-showcase/
├─ flutter/
│  ├─ packages/             # reusable packages (e.g., animated_login)
│  │  └─ animated_login/
│  │     └─ example/        # runnable example for the package
│  ├─ apps/                 # standalone apps (if any)
│  ├─ state_management_examples/
│  └─ dart_design_patterns/
└─ dotnet/
└─ auth-api/             # Minimal API (not managed by Melos)

````

## Prerequisites

- Dart / Flutter SDK installed
- Melos installed:

```bash
  dart pub global activate melos
````

* From the repo root, run:

```bash
melos bootstrap
```

## Common commands

From the **repo root**:

* **Install deps**

  ```bash
  melos run pub:get
  ```
* **Analyze**

  ```bash
  melos run analyze
  ```
* **Format**

  ```bash
  melos run format
  ```
* **Test (all)**

  ```bash
  melos run test
  ```
* **Run animated_login example (web)**
  Ensure your .NET API is running (e.g., `http://localhost:5271`), then:

  ```bash
  melos run example:animated_login:web
  ```

## Adding a new package

1. Create a folder under `flutter/packages/your_package`.
2. Initialize it (`flutter create --template=package your_package` or `dart create -t package your_package`).
3. Ensure its `pubspec.yaml` has a `name`, `environment`, and dependencies.
4. Re-run `melos bootstrap`.

## Tips

* Use **scoped runs** if you only want to target a subset:

  ```bash
  melos exec --scope="animated_login" -- flutter analyze
  ```
* Prefer **Dart value objects and use cases** in package code; keep **backend adapters** in the app layer to stay backend-agnostic.
* Keep examples minimal: they are the “hello world” for consumers of each package.

