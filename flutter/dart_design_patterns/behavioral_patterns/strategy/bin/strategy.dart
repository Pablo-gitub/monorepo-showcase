// STRATEGY — console demo (shipping cost)

class Size3D {
  final double w, h, d; // cm
  const Size3D(this.w, this.h, this.d);
  double volume() => w * h * d;
}

class Shipment {
  final String itemName;
  final double weightKg;
  final Size3D size;
  const Shipment(this.itemName, this.weightKg, this.size);
}

abstract class ShippingCostStrategy {
  double cost(Shipment s);
  String get name;
}

class StandardStrategy implements ShippingCostStrategy {
  @override
  String get name => 'Standard';
  @override
  double cost(Shipment s) {
    final base = 3.5;
    final weight = s.weightKg * 2.0; // 2 €/kg
    final volumetric = (s.size.volume() / 5000.0); // naive
    return double.parse((base + weight + volumetric).toStringAsFixed(2));
  }
}

class ExpressStrategy implements ShippingCostStrategy {
  @override
  String get name => 'Express';
  @override
  double cost(Shipment s) {
    final base = 8.0;
    final weight = s.weightKg * 3.0;
    return double.parse((base + weight).toStringAsFixed(2));
  }
}

class PickupPointStrategy implements ShippingCostStrategy {
  @override
  String get name => 'PickupPoint';
  @override
  double cost(Shipment s) {
    // Flat cheap, ignores size/weight
    return 2.49;
  }
}

void main() {
  final s1 = Shipment('T-Shirt', 0.2, const Size3D(30, 2, 25));
  final s2 = Shipment('Phone', 0.4, const Size3D(20, 10, 5));

  final strategies = [
    StandardStrategy(),
    ExpressStrategy(),
    PickupPointStrategy(),
  ];

  for (final s in [s1, s2]) {
    print('Item: ${s.itemName}');
    for (final st in strategies) {
      print('  ${st.name}: €${st.cost(s)}');
    }
  }
}