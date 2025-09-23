// BUILDER — console demo (Shipment)

class Size3D {
  final double w, h, d; // cm
  const Size3D(this.w, this.h, this.d);
  double volume() => w * h * d;
  @override
  String toString() => '($w x $h x $d cm)';
}

class Shipment {
  final String itemName;
  final double weightKg;
  final Size3D size;
  final String? destination;
  final bool insured;
  final bool fragile;
  final String priority; // "Standard" | "Express"
  final String? notes;

  const Shipment._({
    required this.itemName,
    required this.weightKg,
    required this.size,
    required this.destination,
    required this.insured,
    required this.fragile,
    required this.priority,
    required this.notes,
  });

  @override
  String toString() =>
      'Shipment(item:$itemName, weight:$weightKg kg, size:$size, '
      'dest:${destination ?? "-"}, insured:$insured, fragile:$fragile, '
      'priority:$priority, notes:${notes ?? "-"})';
}

class ShipmentBuilder {
  // required
  final String itemName;
  final double weightKg;
  final Size3D size;

  // optional (defaults)
  String? _destination;
  bool _insured = false;
  bool _fragile = false;
  String _priority = 'Standard';
  String? _notes;

  ShipmentBuilder({
    required this.itemName,
    required this.weightKg,
    required this.size,
  });

  get priority => this._priority;

  get insured => this._insured;

  ShipmentBuilder withDestination(String dest) { _destination = dest.trim(); return this; }
  ShipmentBuilder withInsured(bool v) { _insured = v; return this; }
  ShipmentBuilder withFragile(bool v) { _fragile = v; return this; }
  ShipmentBuilder withPriority(String v) {
    final p = v.trim();
    if (p.isNotEmpty) _priority = p[0].toUpperCase() + p.substring(1).toLowerCase();
    return this;
  }
  ShipmentBuilder withNotes(String v) { _notes = v.trim(); return this; }

  Shipment build() {
    if (itemName.trim().isEmpty) {
      throw ArgumentError('itemName cannot be empty');
    }
    if (weightKg <= 0) {
      throw ArgumentError('weightKg must be > 0');
    }
    if (size.w <= 0 || size.h <= 0 || size.d <= 0) {
      throw ArgumentError('size dimensions must be > 0');
    }
    // Example rule: Express suggests insured by default (if not explicitly set)
    final insured = _insured || _priority == 'Express';

    return Shipment._(
      itemName: itemName.trim(),
      weightKg: weightKg,
      size: size,
      destination: _destination?.isEmpty == true ? null : _destination,
      insured: insured,
      fragile: _fragile,
      priority: _priority,
      notes: _notes?.isEmpty == true ? null : _notes,
    );
  }
}

void main() {
  final standard = ShipmentBuilder(
    itemName: 'Phone',
    weightKg: 0.4,
    size: const Size3D(20, 10, 5),
  )
    .withDestination('Rome IT')
    .withFragile(true)
    .withNotes('Leave at reception')
    .build();

  final express = ShipmentBuilder(
    itemName: 'T-Shirt',
    weightKg: 0.2,
    size: const Size3D(30, 2, 25),
  )
    .withPriority('express') // auto-capitalized + implies insured
    .build();

  print(standard);
  print(express);
}