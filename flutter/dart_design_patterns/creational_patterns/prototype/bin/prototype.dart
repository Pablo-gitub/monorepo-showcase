// PROTOTYPE — console demo (Inventory prototypes)

class Size3D {
  final double w, h, d; // cm
  const Size3D(this.w, this.h, this.d);
  @override
  String toString() => '($w x $h x $d cm)';
}

abstract class Prototype<T> {
  T shallowClone();
  T deepClone();
}

class InventoryItemProto implements Prototype<InventoryItemProto> {
  final String name;
  final double weightKg;
  final Size3D size;
  final Map<String, Object> attributes; // e.g., {'color':'white','waterproof':true}

  InventoryItemProto({
    required this.name,
    required this.weightKg,
    required this.size,
    required Map<String, Object> attributes,
  }) : attributes = attributes; // keep ref as-is

  // Pretty
  @override
  String toString() => 'Item(name:$name, weight:$weightKg kg, size:$size, attrs:$attributes)';

  // --- Prototype impl ---
  @override
  InventoryItemProto shallowClone() => InventoryItemProto(
        name: name,
        weightKg: weightKg,
        size: size, // immutable value object here
        attributes: attributes, // same Map reference (SHARED)
      );

  @override
  InventoryItemProto deepClone() => InventoryItemProto(
        name: name,
        weightKg: weightKg,
        size: Size3D(size.w, size.h, size.d), // copy the value object
        attributes: Map<String, Object>.from(attributes), // new Map (CLONED)
      );
}

void main() {
  final base = InventoryItemProto(
    name: 'Jacket',
    weightKg: 1.2,
    size: const Size3D(65, 6, 55),
    attributes: {'color': 'navy', 'waterproof': true},
  );

  final shallow = base.shallowClone();
  final deep = base.deepClone();
  // Modify attributes in both clones
  shallow.attributes['color'] = 'black';
  deep.attributes['color'] = 'red';

  print('Base    -> $base');    // color become 'black'
  print('Shallow -> $shallow'); // color 'black'
  print('Deep    -> $deep');    // color 'red'
}
