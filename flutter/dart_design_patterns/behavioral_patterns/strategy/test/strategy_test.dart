import 'package:test/test.dart';
import '../bin/strategy.dart' as demo;

void main() {
  test('Standard vs Express vs Pickup cost differ consistently', () {
    final s = demo.Shipment('Phone', 0.4, const demo.Size3D(20, 10, 5));
    final std = demo.StandardStrategy().cost(s);
    final exp = demo.ExpressStrategy().cost(s);
    final pp  = demo.PickupPointStrategy().cost(s);

    expect(std, isNot(exp));
    expect(pp, lessThan(std));
    expect(exp, greaterThan(std));
  });

  test('Costs are deterministic for given input', () {
    final s = demo.Shipment('T-Shirt', 0.2, const demo.Size3D(30, 2, 25));
    expect(demo.StandardStrategy().cost(s), 4.2); // 3.5 + 0.4 + (1500/5000=0.3)
    expect(demo.ExpressStrategy().cost(s), 8.6);  // 8 + 0.6
    expect(demo.PickupPointStrategy().cost(s), 2.49);
  });
}
