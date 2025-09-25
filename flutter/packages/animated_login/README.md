# animated_login

A minimal Flutter package that provides a **reusable login box widget** following the MVVM pattern.  
The package is meant as a foundation for experimenting with clean architecture, testability, and future UI enhancements.

## Features

- **Login box widget** (`LoginBoxView`)  
  - Two input fields: email and password  
  - Password visibility toggle  
  - Inline error messages driven by the ViewModel  
  - "Sign in" button with built-in loading state  

- **Clean separation**  
  - `LoginBoxView` (presentation layer, blind view)  
  - `LoginBoxViewModel` (application layer, manages state & delegates to use cases)  
  - Use cases (`SignIn`, `SignOut`) and fake gateway for demo/testing  

## Getting Started

Add the dependency in your `pubspec.yaml`:

```yaml
dependencies:
  animated_login:
    path: ../animated_login
````

Then, use the widget:

```dart
final gw = FakeAuthGateway();
final vm = LoginBoxViewModel(
  signIn: SignInUseCase(gw),
  signOut: SignOutUseCase(gw),
);

LoginBoxView(viewModel: vm);
```

## Example

See the [example app](./example) for a complete runnable demo.

## Roadmap

Planned enhancements:

* **Registration box** (`RegisterBoxView`) for user sign-up
* **Animations** for smoother UX (animated transitions for fields and container)
* **Custom theming** to better integrate into different apps

