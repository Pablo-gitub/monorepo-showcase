# animated_login Example

This is a **demo Flutter app** showcasing how to use the `animated_login` package.  
It renders a simple login screen backed by a **fake in-memory authentication gateway**.

## How it Works

- The app wires the `LoginBoxViewModel` with the `FakeAuthGateway` (no real backend).  
- Users can type an email and password, and press **Sign in**.  
- The ViewModel updates state:
  - Shows a loader while submitting  
  - Displays inline error messages if validation/authentication fails  
  - Shows success state when login succeeds  

## Run the Example

From the `example/` directory, run:

```bash
flutter run
````

You can hot-reload to experiment with different inputs.

## Future Improvements

The package and example will be extended to include:

* A **registration box** for user sign-up flows
* **Animations** for the login box and form fields
* A more realistic **backend integration** (instead of the fake gateway)

---

This example is minimal by design: it is intended to show how the package can be embedded in a Flutter app with almost no boilerplate.


