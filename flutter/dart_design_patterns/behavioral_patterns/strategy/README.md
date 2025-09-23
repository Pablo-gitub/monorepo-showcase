# Strategy (Behavioral) — Shipping Cost

**Intent.** Define a family of algorithms, encapsulate each one, and make them interchangeable.

**Context.** We compute shipping cost with different strategies:
- `StandardStrategy`
- `ExpressStrategy`
- `PickupPointStrategy`

Client code depends on the **strategy interface** only.

