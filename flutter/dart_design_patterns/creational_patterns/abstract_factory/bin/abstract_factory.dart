// ABSTRACT FACTORY — console demo (hardgoods vs apparel)
class Size3D {
  final double w; // cm
  final double h; // cm
  final double d; // cm
  const Size3D(this.w, this.h, this.d);

  double volume() => w * h * d; // cm^3

  @override
  String toString() => '($w cm x $h cm x $d cm)';
}

abstract class InventoryItem {
  double get weightKg;
  Size3D get size; // triple in cm
  String describe();
}

abstract class Packaging {
  String label();
}

// --- Abstract factory ---
abstract class InventoryFactory {
  InventoryItem createItem();
  Packaging createPackaging();
}

// -------- Hardgoods family --------
class HardgoodItem implements InventoryItem {
  HardgoodItem(this.type, this.weightKg, this.size);
  final String type;
  @override final double weightKg;
  @override final Size3D size;

  @override
  String describe() => 'Hardgood(type:$type, weight:$weightKg kg, size:$size)';
}

// -------- Apparel family --------
class ApparelItem implements InventoryItem {
  ApparelItem(this.color, this.sizeLabel, this.weightKg, this.size);
  final String color;
  final String sizeLabel; // e.g., M/L/XL
  @override final double weightKg;
  @override final Size3D size;

  @override
  String describe() => 'Apparel(color:$color, size:$sizeLabel, weight:$weightKg kg, size:$size)';
}

class BoxPackaging implements Packaging {
  const BoxPackaging(this.size);
  final Size3D size;

  @override String label() => 'Box (cardboard) ~${size.volume().toStringAsFixed(0)} cm³';
}

class BagPackaging implements Packaging {
  const BagPackaging(this.sizeLabel);
  final String sizeLabel;

  @override String label() => 'Bag (poly) $sizeLabel';
}

class HardgoodsFactory implements InventoryFactory {
  @override InventoryItem createItem() => HardgoodItem('phone', 0.4, const Size3D(20, 10, 5));
  @override Packaging createPackaging() => BoxPackaging(const Size3D(22, 12, 7));
}

class ApparelFactory implements InventoryFactory {
  @override InventoryItem createItem() => ApparelItem('white', 'M', 0.2, const Size3D(50, 40, 1));
  @override Packaging createPackaging() => BagPackaging('M');
}

void main() {
  final factories = [ApparelFactory(), HardgoodsFactory()];
  for (final f in factories) {
    final item = f.createItem();
    final pack = f.createPackaging();
    print('Factory: ${f.runtimeType}');
    print('  Item: ${item.describe()}');
    print('  Pack: ${pack.label()}');
  }
}

